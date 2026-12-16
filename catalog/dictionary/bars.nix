{ pkgs }:
{
  quickshell = {
    package = pkgs.quickshell;
    provides = [ "bar" ];
  };

}
