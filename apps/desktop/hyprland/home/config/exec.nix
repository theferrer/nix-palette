{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (import ./lua.nix { inherit lib; }) onStart;

  pointer = config.home.pointerCursor or null;
in
{
  wayland.windowManager.hyprland.settings.on = [
    (onStart (
      [
        "wl-paste --type text --watch cliphist store"
        "wl-paste --type image --watch cliphist store"
      ]
      ++ lib.optionals (pointer != null) [
        "hyprctl setcursor ${pointer.name} ${toString pointer.size}"
      ]
      ++ [
        "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1"
        "nm-applet --indicator"
      ]
    ))
  ];
}
