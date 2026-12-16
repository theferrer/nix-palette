{ pkgs }:
{
  zed = {
    package = pkgs.zed-editor;
  };
  phpstorm = {
    package = pkgs.phpstorm;
  };
  clion = {
    package = pkgs.clion;
  };
  goland = {
    package = pkgs.goland;
  };
  datagrip = {
    package = pkgs.datagrip;
  };
  rider = {
    package = pkgs.rider;
  };
  rust-rover = {
    package = pkgs.rust-rover;
  };
  # Catalog key stays `antigravity` (wants.nix references it); upstream renamed
  # the derivation to antigravity-ide and the old name is now a warning alias.
  antigravity = {
    package = pkgs.antigravity-ide;
  };
}
