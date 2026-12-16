{
  config,
  lib,
  pkgs,
  osConfig ? null,
  ...
}:
let
  inherit (lib.lists) optionals;
  inherit (builtins) toString genList concatLists;
  inherit (import ./lua.nix { inherit lib; }) bind bindExec exec;

  # brightnessctl with no -d takes whichever device it enumerates first. On a
  # hybrid-graphics laptop that is the phantom nvidia_0 node the proprietary
  # driver hangs off the dGPU: writing to it moves a counter and nothing else,
  # so the brightness keys look dead while the panel's real device sits
  # untouched. NVreg_RegistryDwords=EnableBrightnessControl=0 does not stop the
  # node from being created, so pick the right device rather than suppress the
  # wrong one. Panel backlights are type "raw"; acpi_video* is "firmware" and
  # is usually the one that does nothing, hence the two-pass preference.
  brightness = pkgs.writeShellApplication {
    name = "canvas-brightness";
    runtimeInputs = [ pkgs.brightnessctl ];
    text = ''
      pick() {
        for d in /sys/class/backlight/*; do
          [ -e "$d/type" ] || continue
          case "$(basename "$d")" in nvidia_*) continue ;; esac
          [ -n "$1" ] && [ "$(cat "$d/type")" != "$1" ] && continue
          basename "$d"
          return 0
        done
        return 1
      }

      dev=$(pick raw || pick "" || true)

      if [ -n "$dev" ]; then
        exec brightnessctl -d "$dev" set "$1" -q
      fi
      exec brightnessctl set "$1" -q
    '';
  };

  conf = if osConfig != null then osConfig else config;
  inherit (conf.canvas) resolved;
  appFor = cap: resolved.capabilityMap.${cap} or null;

  exeFor =
    cap:
    let
      app = appFor cap;
      package = if app == null then null else resolved.software.${app}.package or null;
    in
    if app == null then
      null
    else if package == null then
      app
    else
      lib.getExe package;

  terminal = exeFor "terminal";
  bar = appFor "bar";

  mod = "SUPER";
  shift = "${mod} + SHIFT";
in
{
  wayland.windowManager.hyprland.settings.bind = [

    (bindExec "${mod} + B" (toString (exeFor "browser")))
    (bindExec "${mod} + E" (toString (exeFor "file-manager")))
    (bindExec "${mod} + C" (toString (exeFor "editor")))
    (bindExec "${mod} + Return" (toString terminal))
    (bindExec "${mod} + O" "obsidian")

    (bind "${mod} + Q" "hl.dsp.window.close()" { })
    (bind "${mod} + F" "hl.dsp.window.fullscreen()" { })
    (bind "${mod} + Space" "hl.dsp.window.float()" { })
    (bind "${mod} + P" "hl.dsp.window.pseudo()" { })
    (bind "${mod} + S" ''hl.dsp.layout("togglesplit")'' { })

    (bind "${mod} + g" "hl.dsp.group.toggle()" { })
    (bind "${mod} + tab" "hl.dsp.group.next()" { })

    (bind "${mod} + code:49" ''hl.dsp.workspace.toggle_special("special")'' { })
    (bind "${shift} + code:49" ''hl.dsp.window.move({ workspace = "special:special" })'' { })

    (bindExec "Print" "hyprshot -m region --clipboard-only --freeze --silent")
    (bindExec "${shift} + S" "hyprshot -m region --freeze --silent")
    (bindExec "${shift} + W" "hyprshot -m window --silent")
    (bindExec "${shift} + M" "hyprshot -m output --silent")

    (bindExec "${mod} + ALT + R" "screenrec region")
    (bindExec "${mod} + ALT + M" "screenrec screen")
    (bindExec "${mod} + ALT + A" "screenrec region --audio")

    (bindExec "${shift} + P" "hyprpicker -a -f hex")

    (bindExec "${mod} + G" "${toString terminal} -e lazygit")
    (bindExec "${shift} + D" "${toString terminal} -e lazydocker")
    (bindExec "${shift} + B" "${toString terminal} -e btop")
    (bindExec "${shift} + E" "${toString terminal} -e yazi")

    (bind "${mod} + mouse_down" ''hl.dsp.focus({ workspace = "e+1" })'' { })
    (bind "${mod} + mouse_up" ''hl.dsp.focus({ workspace = "e-1" })'' { })

    (bindExec "XF86AudioMute" "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
    (bindExec "XF86AudioMicMute" "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")

    (bindExec "XF86AudioPlay" "playerctl play-pause")
    (bindExec "XF86AudioPause" "playerctl play-pause")
    (bindExec "XF86AudioNext" "playerctl next")
    (bindExec "XF86AudioPrev" "playerctl previous")

    (bind "${mod} + mouse:272" "hl.dsp.window.drag()" { mouse = true; })
    (bind "${mod} + mouse:273" "hl.dsp.window.resize()" { mouse = true; })
  ]
  ++ map (b: bind (lib.head b) (exec (lib.last b)) { repeating = true; }) [
    [
      "XF86AudioRaiseVolume"
      "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"
    ]
    [
      "XF86AudioLowerVolume"
      "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
    ]
    [
      "XF86MonBrightnessUp"
      "${lib.getExe brightness} 5%+"
    ]
    [
      "XF86MonBrightnessDown"
      "${lib.getExe brightness} 5%-"
    ]
  ]
  ++ optionals (bar == "dms") [
    (bindExec "${mod} + L" "dms ipc call lock lock")
    (bindExec "${mod} + D" "dms ipc call spotlight toggle")
    (bindExec "${mod} + escape" "dms ipc call session toggle")
    (bindExec "${shift} + R" "dms restart")
    (bindExec "${mod} + Period" "dms ipc call emoji toggle")
    (bindExec "${mod} + V" "dms ipc call clipboard toggle")
    (bindExec "${mod} + N" "dms ipc call notifications toggle")
  ]
  ++ (concatLists (
    genList (
      x:
      let
        ws = toString (x + 1);
        key = toString (lib.mod (x + 1) 10);
      in
      [
        (bind "${mod} + ${key}" "hl.dsp.focus({ workspace = ${ws} })" { })
        (bind "${shift} + ${key}" "hl.dsp.window.move({ workspace = ${ws} })" { })
      ]
    ) 10
  ));
}
