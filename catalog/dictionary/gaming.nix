{ pkgs }:
{
  heroic = {
    package = pkgs.heroic;
  };

  # Epic's own client, a native preview (pkgs/epic-games-launcher). Heroic
  # above still covers the Epic library on its own.
  epic-games-launcher.package = pkgs.epic-games-launcher;

  bottles = {
    package = pkgs.bottles;
  };

  gamescope = {
    package = pkgs.gamescope;
  };

  goverlay = {
    package = pkgs.goverlay;
  };

  wine = {
    package = pkgs.wine;
  };

  protontricks = {
    package = pkgs.protontricks;
  };

  r2modman = {
    package = pkgs.r2modman;
  };

  minecraft = {
    package = pkgs.prismlauncher;
  };

}
