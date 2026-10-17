# Ghidra for reverse engineering: the nixpkgs Ghidra with the extensions the
# palette's RE tooling relies on, all in one tree.
#
#   ghidra-lx-loader  imports LE/LX executables (DOS/4GW, OS/2, VxD)
#   reva              ReVa's GUI MCP server, on ports.nix's port
#   ghidra-mcp        GhidraMCP's GUI plugin, on ports.nix's port
#   findcrypt         flags crypto constants during analysis
#
# withExtensions is not a full install: it holds only Ghidra/Extensions and
# its launchers find them through NIX_GHIDRAHOME. Tools that start Ghidra
# themselves (REA, PyGhidra) need passthru.env: GHIDRA_INSTALL_DIR for the
# base install, NIX_GHIDRAHOME for these extensions and JAVA_HOME for the JDK
# Ghidra is built with. passthru.wrapperArgs sets them as defaults.
{
  lib,
  ghidra,
  openjdk21,
  ghidra-extensions,
  ghidra-lx-loader,
  ghidra-mcp,
}:
let
  ports = import ./ports.nix;

  reva = ghidra-extensions.reva.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace src/main/java/reva/plugin/ConfigManager.java \
        --replace-fail "DEFAULT_PORT = 8080" "DEFAULT_PORT = ${toString ports.reva}"
    '';
  });

  withExtensions = ghidra.withExtensions (p: [
    reva
    ghidra-lx-loader
    ghidra-mcp.extension
    p.findcrypt
  ]);

  env = {
    GHIDRA_INSTALL_DIR = "${ghidra}/lib/ghidra";
    NIX_GHIDRAHOME = "${withExtensions}/lib/ghidra/Ghidra";
    JAVA_HOME = openjdk21.home;
  };
in
withExtensions.overrideAttrs (old: {
  passthru = (old.passthru or { }) // {
    inherit ports ghidra env;
    wrapperArgs = lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "--set-default ${k} ${v}") env);
  };
})
