{
  config,
  lib,
  canvasLib,
  ...
}:
lib.mkIf (canvasLib.isActive config "appimage-run") {
  # Installs appimage-run and registers it with binfmt, so a downloaded
  # AppImage runs with a plain ./App.AppImage instead of failing on the
  # missing FHS loader.
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
