{
  config,
  lib,
  canvasLib,
  pkgs,
  ...
}:
let
  inherit (config.canvas) resolved;
  onHyprland = (resolved.capabilityMap.desktop or null) == "hyprland";

  hyprBin = lib.makeBinPath (builtins.attrValues { inherit (pkgs) hyprland coreutils systemd; });

  # Hyprland 0.57 dropped hyprctl keyword along with hyprlang; options change
  # through Lua.
  hyprctlEval = lua: ''
    export PATH=$PATH:${hyprBin}
    sig=$(ls -w1 "''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/hypr" 2>/dev/null | tail -1)
    [ -n "$sig" ] && export HYPRLAND_INSTANCE_SIGNATURE="$sig"
    hyprctl eval '${lua}'
  '';

  startscript = pkgs.writeShellScript "gamemode-start" ''
    ${lib.optionalString onHyprland (
      hyprctlEval "hl.config({ decoration = { blur = { enabled = false } }, animations = { enabled = false } })"
    )}
    ${pkgs.libnotify}/bin/notify-send -a 'Gamemode' 'Optimizations activated'
  '';

  endscript = pkgs.writeShellScript "gamemode-end" ''
    ${lib.optionalString onHyprland (
      hyprctlEval "hl.config({ decoration = { blur = { enabled = true } }, animations = { enabled = true } })"
    )}
    ${pkgs.libnotify}/bin/notify-send -a 'Gamemode' 'Optimizations deactivated'
  '';
in
lib.mkIf (canvasLib.isActive config "gamemode") {
  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general = {
        softrealtime = "auto";
        renice = 15;
      };
      custom = {
        start = startscript.outPath;
        end = endscript.outPath;
      };
    };
  };
}
