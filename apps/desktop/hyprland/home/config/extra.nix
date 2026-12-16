{
  config,
  lib,
  osConfig ? null,
  ...
}:
let
  conf = if osConfig != null then osConfig else config;
  inherit (import ./lua.nix { inherit lib; }) bind;

  monitors = map (m: m.name) conf.canvas.hardware.monitors;

  # Workspaces 1-5 on the first monitor (1 its default), 6-10 on the second.
  workspaceRules = builtins.genList (
    x:
    let
      ws = x + 1;
    in
    {
      workspace = toString ws;
      monitor = builtins.elemAt monitors (if ws <= 5 then 0 else 1);
    }
    // lib.optionalAttrs (ws == 1) { default = true; }
  ) 10;

  repeatBinds = map (b: bind (lib.head b) (lib.last b) { repeating = true; });
in
{
  wayland.windowManager.hyprland = {
    settings = {
      workspace_rule = lib.optionals (builtins.length monitors >= 2) workspaceRules;

      bind = [
        (bind "SUPER + M" ''hl.dsp.submap("move")'' { })
        (bind "SUPER + R" ''hl.dsp.submap("resize")'' { })
      ];
    };

    # █▀▄▀█ █▀█ █░█ █▀▀
    # █░▀░█ █▄█ ▀▄▀ ██▄
    submaps.move.settings.bind =
      repeatBinds (
        map
          (k: [
            (lib.head k)
            ''hl.dsp.window.move({ direction = "${lib.last k}" })''
          ])
          [
            [
              "left"
              "left"
            ]
            [
              "right"
              "right"
            ]
            [
              "up"
              "up"
            ]
            [
              "down"
              "down"
            ]
            [
              "j"
              "left"
            ]
            [
              "l"
              "right"
            ]
            [
              "i"
              "up"
            ]
            [
              "k"
              "down"
            ]
          ]
      )
      ++ [ (bind "escape" ''hl.dsp.submap("reset")'' { }) ];

    # █▀█ █▀▀ █▀ █ ▀█ █▀▀
    # █▀▄ ██▄ ▄█ █ █▄ ██▄
    submaps.resize.settings.bind =
      repeatBinds (
        map
          (k: [
            (lib.head k)
            "hl.dsp.window.resize({ x = ${lib.elemAt k 1}, y = ${lib.last k}, relative = true })"
          ])
          [
            [
              "left"
              "-20"
              "0"
            ]
            [
              "right"
              "20"
              "0"
            ]
            [
              "up"
              "0"
              "-20"
            ]
            [
              "down"
              "0"
              "20"
            ]
            [
              "h"
              "-20"
              "0"
            ]
            [
              "j"
              "20"
              "0"
            ]
            [
              "i"
              "0"
              "-20"
            ]
            [
              "k"
              "0"
              "20"
            ]
          ]
      )
      ++ [ (bind "escape" ''hl.dsp.submap("reset")'' { }) ];
  };
}
