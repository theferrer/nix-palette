# Quiver Launcher: downloads, updates and runs apps (and their mods) straight
# from GitHub/GitLab releases. A self-contained .NET/Avalonia build that ships
# only as an AppImage. Its own updater (Velopack) cannot write to the store, so
# updates come from bumping the version here.
#
# What it downloads are plain Linux binaries and AppImages; they run because
# the nix-ld and appimage-run entries set up the loader and binfmt for them.
{
  lib,
  appimageTools,
  fetchurl,
}:
let
  pname = "quiver-launcher";
  version = "3.5.1";

  src = fetchurl {
    url = "https://github.com/tgeorgiadis/quiver-launcher/releases/download/v${version}/QuiverLauncher-linux-x64.AppImage";
    name = "QuiverLauncher-${version}-x64.AppImage";
    hash = "sha256-qM1TmLba6SS87Ans4XgcA8v9cymGdUdvJvwcBy08Yps=";
  };

  extracted = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: [ pkgs.icu ];

  extraInstallCommands = ''
    install -Dm644 ${extracted}/QuiverLauncher.desktop \
      $out/share/applications/quiver-launcher.desktop
    substituteInPlace $out/share/applications/quiver-launcher.desktop \
      --replace-fail 'Exec=QuiverLauncher' 'Exec=${pname}' \
      --replace-fail 'Name=QuiverLauncher' 'Name=Quiver Launcher' \
      --replace-fail 'StartupWMClass=QuiverLauncher' 'StartupWMClass=QuiverLauncher.Desktop'
    install -Dm644 ${extracted}/QuiverLauncher.png \
      $out/share/icons/hicolor/256x256/apps/QuiverLauncher.png
  '';

  meta = {
    description = "Download and run apps and mods from GitHub and GitLab releases";
    homepage = "https://github.com/tgeorgiadis/quiver-launcher";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
