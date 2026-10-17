# GhidraMCP: an MCP server over Ghidra. Two halves from one source:
#
#   passthru.extension  the Ghidra plugin; serves the open program over HTTP
#   ghidra-mcp          the MCP server (stdio) that talks to that plugin, or
#                       with --headless runs Ghidra itself through PyGhidra
#
# Upstream's port default is 8080 on both sides, the same as ReVa's; both are
# moved to ports.nix's value so the two plugins can run in one Ghidra.
{
  lib,
  fetchFromGitHub,
  python3Packages,
  ghidra,
}:
let
  port = toString (import ../ghidra-re/ports.nix).ghidra-mcp;
  version = "2.0";

  src = fetchFromGitHub {
    owner = "LaurieWired";
    repo = "GhidraMCP";
    tag = version;
    hash = "sha256-kd7ITLhjT6KJL/sWUX8ySskhZh6nCzDG6AILgtJqJPM=";
  };

  meta = {
    description = "MCP server exposing Ghidra's analysis of the open program";
    homepage = "https://github.com/LaurieWired/GhidraMCP";
    license = lib.licenses.asl20;
  };

  extension = ghidra.buildGhidraExtension {
    pname = "ghidra-mcp-extension";
    inherit version src meta;
    sourceRoot = "${src.name}/extension";

    postPatch = ''
      substituteInPlace src/main/java/com/lauriewired/GhidraMCPPlugin.java \
        --replace-fail "DEFAULT_PORT = 8080" "DEFAULT_PORT = ${port}"
    '';
  };
in
python3Packages.buildPythonApplication {
  pname = "ghidra-mcp";
  inherit version src;
  pyproject = true;

  postPatch = ''
    substituteInPlace src/ghidra_mcp/backend.py \
      --replace-fail '"http://127.0.0.1:8080/"' '"http://127.0.0.1:${port}/"'
  '';

  build-system = [ python3Packages.hatchling ];
  dependencies = with python3Packages; [
    mcp
    requests
    pyghidra
  ];
  # nixpkgs' mcp trails upstream's >=1.30 floor by a minor; the API it uses is
  # the same.
  pythonRelaxDeps = [ "mcp" ];

  pythonImportsCheck = [ "ghidra_mcp" ];

  passthru = { inherit extension; };

  meta = meta // {
    mainProgram = "ghidra-mcp";
  };
}
