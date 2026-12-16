# Epic Games Launcher, the native Linux client (EGLv2, an official preview
# since 2026-10-14). Epic ships it only as an AppImage that bundles its own
# GTK, WebKitGTK and EOS SDK; it runs Windows games through GE-Proton, which it
# fetches itself. Heroic stays the way to play the Epic library until this
# leaves preview.
#
# Pinned to Epic's versioned build URL. Old builds do get pulled (0.98.1 went
# 403 within two months), so a failed fetch here means bump, not mirror. To
# update, read the version the official endpoint redirects to:
#   curl -sIL -o /dev/null -w '%{url_effective}\n' \
#     https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.AppImage
{
  lib,
  appimageTools,
  fetchurl,
}:
let
  pname = "epic-games-launcher";
  version = "0.137.0";
  build = "${version}%2Bgee72a20";

  src = fetchurl {
    url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${build}/Linux/EpicGamesLauncher-x86_64.AppImage?launcherfilename=EpicGamesLauncher-x86_64.AppImage";
    name = "EpicGamesLauncher-${version}-x86_64.AppImage";
    hash = "sha256-sKJ2BK8FEena4bUV+bBC0bgB6j8x0WIpoP0ti9uKmN0=";
  };

  extracted = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # Proton runs inside this FHS env, and Wine's schannel and bcrypt load
  # GnuTLS for TLS and ECDSA. Without it every HTTPS call from the game fails:
  # Fortnite stops at "Connection to the Content Distribution Network failed!
  # Curl Code: 35" and its anti-cheat check reports "unknown authority".
  extraPkgs = pkgs: [ pkgs.gnutls ];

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

  # The desktop entry also registers com.epicgames.launcher:// links, which the
  # browser hands back after signing in.
  extraInstallCommands = ''
    install -Dm644 ${extracted}/epic-games-launcher.desktop \
      $out/share/applications/epic-games-launcher.desktop
    substituteInPlace $out/share/applications/epic-games-launcher.desktop \
      --replace-fail 'Exec=EpicGamesLauncher' 'Exec=${pname}'
    cp -r --no-preserve=mode ${extracted}/usr/share/icons $out/share/
  '';

  meta = {
    description = "Epic Games Launcher, native Linux preview";
    homepage = "https://launcher.epicgames.com/";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
