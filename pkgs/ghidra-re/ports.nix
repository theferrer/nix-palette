# Loopback ports the Ghidra GUI's two MCP plugins listen on. Both upstreams
# default to 8080 and would collide; the palette patches these defaults in at
# build time, so the GUI comes up on them with no per-user Tool Options edit.
{
  reva = 18080;
  ghidra-mcp = 18081;
}
