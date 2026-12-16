{
  config,
  lib,
  pkgs,
  osConfig ? null,
  ...
}:
let
  conf = if osConfig != null then osConfig else config;
  isLaptop = conf.canvas.machine.formFactor == "laptop";

  hyprland-power-mode = pkgs.writeShellApplication {
    name = "hyprland-power-mode";
    runtimeInputs = with pkgs; [
      coreutils
      gawk
      hyprland
    ];
    text = ''
      POWER_STATE="battery"

      for ac in /sys/class/power_supply/AC*/online; do
        if [ -f "$ac" ]; then
          if [ "$(cat "$ac")" = "1" ]; then
            POWER_STATE="ac"
            break
          fi
        fi
      done

      if [ -f /sys/class/power_supply/ACAD/online ]; then
        if [ "$(cat /sys/class/power_supply/ACAD/online)" = "1" ]; then
          POWER_STATE="ac"
        fi
      fi

      echo "Power state: $POWER_STATE"

      HYPR_INSTANCE=$(find "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/hypr" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | head -n 1)
      if [ -z "$HYPR_INSTANCE" ]; then
        echo "Hyprland not running, skipping"
        exit 0
      fi

      export HYPRLAND_INSTANCE_SIGNATURE="$HYPR_INSTANCE"

      # hyprctl keyword went with hyprlang in 0.57; settings change through
      # Lua now, the same hl.config and hl.animation calls as the config.
      anim() {
        echo "hl.animation({ leaf = \"$1\", enabled = true, speed = $2, bezier = \"$3\", style = \"$4\" })"
      }

      if [ "$POWER_STATE" = "ac" ]; then
        echo "Switching to AC mode: Full effects"
        speed=4
        popin="85%"
        hyprctl eval "hl.config({ decoration = {
          blur = { enabled = true, passes = 3, size = 10 },
          shadow = { enabled = true, range = 20 },
          dim_inactive = true, dim_strength = 0.1,
        } })"
      else
        echo "Switching to Battery mode: Optimized for power saving"
        speed=2
        popin="90%"
        hyprctl eval "hl.config({ decoration = {
          blur = { enabled = false },
          shadow = { enabled = false },
          dim_inactive = false,
        } })"
      fi

      hyprctl eval "$(anim windowsIn "$speed" md2 "popin $popin")
        $(anim windowsOut "$speed" smoothOut "popin $popin")
        $(anim windowsMove "$speed" softAcDecel slide)
        $(anim workspaces "$speed" overshot slide)"

      echo "Hyprland power mode updated successfully"
    '';
  };
in
lib.mkIf isLaptop {
  systemd.user.services.hyprland-power-monitor = {
    Unit = {
      Description = "Monitor AC/Battery state and adjust Hyprland settings";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      Type = "oneshot";
      ExecStart = "${lib.getExe hyprland-power-mode}";
      RemainAfterExit = false;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  systemd.user.paths.hyprland-power-monitor = {
    Unit = {
      Description = "Watch for AC/Battery state changes";
      PartOf = [ "graphical-session.target" ];
    };

    Path = {
      PathChanged = [
        "/sys/class/power_supply/AC0/online"
        "/sys/class/power_supply/AC1/online"
        "/sys/class/power_supply/ACAD/online"
      ];
      Unit = "hyprland-power-monitor.service";
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  wayland.windowManager.hyprland.settings.on = [
    ((import ./config/lua.nix { inherit lib; }).onStart [ (lib.getExe hyprland-power-mode) ])
  ];
}
