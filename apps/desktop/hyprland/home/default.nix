{
  imports = [
    ./config
    ./power-aware.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;

    # Hyprland 0.57 reads only hyprland.lua; a hyprland.conf next to it is
    # ignored without a word, and Hyprland writes its example config instead.
    configType = "lua";

    systemd.enable = false;
  };
}
