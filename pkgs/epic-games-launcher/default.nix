# Epic Games Launcher, the native Linux client (EGLv2, an official preview
# since 2026-10-14). Epic ships it only as an AppImage that bundles its own
# GTK, WebKitGTK and EOS SDK; it runs Windows games through GE-Proton, which it
# fetches itself. Heroic stays the way to play the Epic library until this
# leaves preview.
#
# Not pinned: Epic releases almost weekly, pulls old builds (0.98.1 went 403
# within two months) and the launcher won't go past its update prompt below
# the current one. So, like Steam's bootstrap, Nix ships only the runtime: the
# FHS env, GnuTLS for Proton and the URL handler. On every start the wrapper
# asks Epic's installer endpoint which build is current and, if it is new,
# downloads and unpacks it under $XDG_DATA_HOME/epic-games-launcher. The build
# before it is kept, and an offline start runs the newest one on disk.
{
  lib,
  appimageTools,
  buildFHSEnv,
  writeShellScript,
  makeDesktopItem,
  coreutils,
  curl,
  gnugrep,
  gnused,
}:
let
  pname = "epic-games-launcher";

  endpoint = "https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.AppImage";

  launch = writeShellScript "${pname}-launch" ''
    set -u
    PATH=${
      lib.makeBinPath [
        coreutils
        curl
        gnugrep
        gnused
      ]
    }:$PATH

    data=''${XDG_DATA_HOME:-$HOME/.local/share}
    root=$data/${pname}
    mkdir -p "$root"

    # The endpoint redirects to .../EGLv2/<version>%2B<commit>/Linux/...
    url=$(curl -fsSIL --max-time 10 -o /dev/null -w '%{url_effective}' '${endpoint}') || url=
    build=$(printf '%s' "$url" | sed -n 's|.*/EGLv2/\([^/]*\)/Linux/.*|\1|p' | sed 's/%2[Bb]/+/')

    if [ -n "$build" ] && [ ! -x "$root/$build/AppRun" ]; then
      tmp=$(mktemp -d "$root/.download.XXXXXX")
      echo "${pname}: updating to $build" >&2
      (
        curl -fsL --retry 3 -o "$tmp/launcher.AppImage" "$url" &&
          appimage-exec.sh -x "$tmp/root" "$tmp/launcher.AppImage" >/dev/null 2>&1
      ) | zenity --progress --pulsate --auto-close --no-cancel \
        --title="Epic Games Launcher" --text="Updating to $build..." 2>/dev/null
      if [ -x "$tmp/root/AppRun" ]; then
        mv "$tmp/root" "$root/$build"
        ln -sfn "$build" "$root/current"
        # Icons for the desktop entry, which has no build of its own to take
        # them from.
        mkdir -p "$data/icons"
        cp -r --no-preserve=mode "$root/$build/usr/share/icons/hicolor" "$data/icons/"
        # Keep the new build and the one before it.
        ls -1t "$root" | grep -vx current | tail -n +3 | while read -r old; do
          rm -rf "''${root:?}/$old"
        done
      else
        echo "${pname}: could not fetch $build, running what is installed" >&2
      fi
      rm -rf "$tmp"
    fi

    if [ ! -x "$root/current/AppRun" ]; then
      msg="Could not download the launcher. Check the connection and try again."
      echo "${pname}: $msg" >&2
      zenity --error --title="Epic Games Launcher" --text="$msg" 2>/dev/null
      exit 1
    fi

    exec appimage-exec.sh -w "$(readlink -f "$root/current")" -- "$@"
  '';

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Epic Games Launcher";
    comment = "Epic Games Launcher";
    exec = "${pname} %u";
    icon = "EpicGamesLauncher";
    categories = [ "Game" ];
    startupWMClass = "EpicGamesLauncher";
    # Registers com.epicgames.launcher:// links, which the browser hands back
    # after signing in.
    mimeTypes = [ "x-scheme-handler/com.epicgames.launcher" ];
  };
in
buildFHSEnv (
  appimageTools.defaultFhsEnvArgs
  // {
    inherit pname;
    version = "0-unstable-self-updating";

    # Proton runs inside this FHS env, and Wine's schannel and bcrypt load
    # GnuTLS for TLS and ECDSA. Without it every HTTPS call from the game fails:
    # Fortnite stops at "Connection to the Content Distribution Network failed!
    # Curl Code: 35" and its anti-cheat check reports "unknown authority".
    targetPkgs =
      pkgs:
      [
        appimageTools.appimage-exec
        pkgs.gnutls
      ]
      ++ appimageTools.defaultFhsEnvArgs.targetPkgs pkgs;

    runScript = launch;

    # The bundled WebKitGTK leaves empty layers with NVIDIA's DMA-BUF path, and
    # on Wayland trips explicit sync instead; the same workaround Epic's Flatpak
    # packagers apply. A value the user already set wins.
    profile = ''
      if [ -e /dev/nvidiactl ] || [ -e /dev/nvidia0 ]; then
        if [ -n "''${WAYLAND_DISPLAY:-}" ] && [ "''${GDK_BACKEND:-}" != x11 ]; then
          export __NV_DISABLE_EXPLICIT_SYNC=''${__NV_DISABLE_EXPLICIT_SYNC-1}
        else
          export WEBKIT_DISABLE_DMABUF_RENDERER=''${WEBKIT_DISABLE_DMABUF_RENDERER-1}
        fi
      fi
    '';

    extraInstallCommands = ''
      install -Dm644 ${desktopItem}/share/applications/${pname}.desktop \
        $out/share/applications/${pname}.desktop
    '';

    meta = {
      description = "Epic Games Launcher, native Linux preview (self-updating)";
      homepage = "https://launcher.epicgames.com/";
      license = lib.licenses.unfree;
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
      platforms = [ "x86_64-linux" ];
      mainProgram = pname;
    };
  }
)
