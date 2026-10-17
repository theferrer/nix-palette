{ pkgs }:
{
  # Ghidra with the LE/LX loader, ReVa, GhidraMCP and findcrypt (pkgs/ghidra-re).
  # Its `ghidra` is the GUI the two GUI-side MCP servers live in.
  ghidra-re.package = pkgs.ghidra-re;

  # MCP servers, all palette derivations. Not registered anywhere by being
  # installed: `re-init` writes them into a project's .mcp.json.
  rea.package = pkgs.rea;
  reva-mcp.package = pkgs.reva-mcp;
  pyghidra-mcp.package = pkgs.pyghidra-mcp;
  ghidra-mcp.package = pkgs.ghidra-mcp;
  r2mcp.package = pkgs.r2mcp;
  re-init.package = pkgs.re-init;

  # Rizin with the Ghidra decompiler plugin; REA drives it too.
  rizin.package = pkgs.rizin.withPlugins (p: [ p.rz-ghidra ]);

  imhex.package = pkgs.imhex;
  dosbox-x-debug.package = pkgs.dosbox-x-debug;
  # Watcom C/C++ (wcc386, wlink, wdump, wdis): the toolchain DOS/4GW games were
  # built with, for test programs and for its object/executable dumpers.
  open-watcom-v2.package = pkgs.open-watcom-v2;
  sox.package = pkgs.sox;
}
