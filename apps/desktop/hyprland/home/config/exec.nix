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
        # The agent's dialog is QML; kvantum is a Qt Widgets style with no
        # Quick Controls module, so under the session's QT_STYLE_OVERRIDE the
        # dialog fails to load and every pkexec request is denied unseen.
        "env -u QT_STYLE_OVERRIDE QT_QUICK_CONTROLS_STYLE=org.kde.desktop ${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1"
        "nm-applet --indicator"
      ]
    ))
  ];
}
