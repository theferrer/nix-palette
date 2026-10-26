# Palette derivations. callPackage sees nixpkgs plus this set, so an entry can
# depend on another one here (the RE tools all build on ghidra-re) whether it
# is reached through the overlay or through the catalog's plain nixpkgs.
pkgs:
let
  callPackage = pkgs.lib.callPackageWith (pkgs // self);
  self = {
    aseprite-mcp = callPackage ./aseprite-mcp { };
    codex-imagegen = callPackage ./codex-imagegen { };
    dosbox-x-debug = callPackage ./dosbox-x-debug { };
    epic-games-launcher = callPackage ./epic-games-launcher { };
    quiver-launcher = callPackage ./quiver-launcher { };
    game-art-init = callPackage ./game-art-init { };
    ghidra-lx-loader = callPackage ./ghidra-lx-loader { };
    ghidra-mcp = callPackage ./ghidra-mcp { };
    ghidra-re = callPackage ./ghidra-re { };
    ghidrecomp = callPackage ./ghidrecomp { };
    pyghidra-mcp = callPackage ./pyghidra-mcp { };
    r2mcp = callPackage ./r2mcp { };
    re-init = callPackage ./re-init { };
    rea = callPackage ./rea { };
    reva-mcp = callPackage ./reva-mcp { };
    mcp-for-blender = callPackage ./mcp-for-blender { };
    pixel-plugin = callPackage ./pixel-plugin { };
    nosqlbooster4mongo = callPackage ./nosqlbooster4mongo { };
    sf-pro = callPackage ./sf-pro { };
    quickshell-fonts = callPackage ./quickshell-fonts { };
    screenrec = callPackage ./screenrec { };
    wl-ocr = callPackage ./wl-ocr { };
  };
in
self
