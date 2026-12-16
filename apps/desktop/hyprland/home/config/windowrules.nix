let
  class = c: { class = "^(${c})$"; };
  title = t: { title = "^(${t})$"; };

  floatClass = c: {
    match = class c;
    float = true;
  };
in
{
  wayland.windowManager.hyprland.settings.window_rule = [
    (floatClass "bitwarden")
    (floatClass "rofi")
    (floatClass "pwvucontrol")
    (floatClass "nm-connection-editor")
    (floatClass "blueman-manager")

    {
      match = class "hyprpicker";
      float = true;
      stay_focused = true;
      border_size = 0;
    }

    {
      match = class "hyprshot";
      no_anim = true;
      no_blur = true;
      border_size = 0;
    }

    {
      match = class "quickshell";
      float = true;
      pin = true;
      stay_focused = true;
      no_blur = true;
    }

    (floatClass "Network")
    (floatClass "xdg-desktop-portal")
    (floatClass "xdg-desktop-portal-gnome")
    (floatClass "transmission-gtk")
    {
      match = class "Bitwarden";
      size = "800 600";
    }

    {
      match = class "1Password";
      float = true;
      min_size = "600 400";
      center = true;
    }

    {
      match = title "HearthstoneOverlay";
      pin = true;
      no_focus = true;
      no_initial_focus = true;
      no_blur = true;
      no_shadow = true;
      opacity = "0.3 0.3";
    }

    {
      match = title "Picture-in-Picture";
      float = true;
    }
    (floatClass "Viewnior")
    (floatClass "download")

    {
      match = title ".*(Disc|WebC)ord.*";
      workspace = "6";
    }

    {
      match = title "Firefox — Sharing Indicator";
      workspace = "special silent";
    }
    {
      match = title ''.*is sharing (your screen|a window)\.'';
      workspace = "special silent";
    }

    {
      match.float = true;
      border_size = 0;
    }
  ];
}
