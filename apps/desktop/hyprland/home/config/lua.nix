# Helpers for Home Manager's Lua rendering of Hyprland settings (configType =
# "lua", which Hyprland 0.57 requires: it no longer reads hyprland.conf). Each
# settings attribute becomes an hl.<name>(...) call; `_args` spreads a list
# into a multi-argument call, and mkLuaInline passes raw Lua through, which is
# what dispatchers and callbacks need.
{ lib }:
let
  inherit (lib.generators) mkLuaInline toLua;

  lua = toLua { };
in
rec {
  inherit lua mkLuaInline;

  # hl.bind(keys, dispatcher[, flags]). `dsp` is a Lua expression: an
  # hl.dsp.* call, or a function for binds that dispatch more than once.
  bind = keys: dsp: flags: {
    _args = [
      keys
      (mkLuaInline dsp)
    ]
    ++ lib.optional (flags != { }) flags;
  };

  exec = cmd: "hl.dsp.exec_cmd(${lua cmd})";

  bindExec = keys: cmd: bind keys (exec cmd) { };

  # One hl.on("hyprland.start") hook per caller; Hyprland runs every hook
  # subscribed to the event, which is the old exec-once.
  onStart = cmds: {
    _args = [
      "hyprland.start"
      (mkLuaInline (
        "function()\n" + lib.concatMapStrings (cmd: "  hl.exec_cmd(${lua cmd})\n") cmds + "end"
      ))
    ];
  };

  curve = name: p0: p1: {
    _args = [
      name
      {
        type = "bezier";
        points = [
          p0
          p1
        ];
      }
    ];
  };
}
