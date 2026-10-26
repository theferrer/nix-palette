{
  config,
  lib,
  canvasLib,
  pkgs,
  ...
}:
let
  fhs = pkgs.appimageTools.defaultFhsEnvArgs;
in
lib.mkIf (canvasLib.isActive config "nix-ld") {
  # Prebuilt binaries (release downloads, language toolchains, editor and
  # Quiver-fetched apps) look for /lib64/ld-linux-x86-64.so.2 and a usual set
  # of shared libraries. The library set is the one appimage-run gives
  # AppImages, which covers CLI tools as well as GTK, Qt, Electron and SDL apps.
  programs.nix-ld = {
    enable = true;
    libraries = lib.unique (fhs.targetPkgs pkgs ++ fhs.multiPkgs pkgs);
  };
}
