# pyghidra-mcp: a headless MCP server (stdio) over PyGhidra, with project-wide
# search across several binaries. Starts the extended Ghidra itself, so the
# LE loader is available to its imports.
{
  lib,
  python3Packages,
  fetchPypi,
  makeWrapper,
  ghidrecomp,
  ghidra-re,
}:
python3Packages.buildPythonApplication rec {
  pname = "pyghidra-mcp";
  version = "0.2.7";
  format = "wheel";

  src = fetchPypi {
    pname = "pyghidra_mcp";
    inherit version format;
    dist = "py3";
    python = "py3";
    hash = "sha256-rCXhQgfiVilF8Y3aC4UBHDEc5H7ZXxqyCyyUCrgVwxA=";
  };

  dependencies = with python3Packages; [
    chromadb
    click
    click-option-group
    ghidrecomp
    # Upstream pins mcp<2; nixpkgs keeps the 1.x line as mcp_1.
    mcp_1
    pyghidra
  ];
  nativeBuildInputs = [ makeWrapper ];

  postFixup = ''
    wrapProgram $out/bin/pyghidra-mcp ${ghidra-re.wrapperArgs}
  '';

  pythonImportsCheck = [ "pyghidra_mcp" ];

  meta = {
    description = "Headless Ghidra MCP server built on PyGhidra";
    homepage = "https://github.com/clearbluejar/pyghidra-mcp";
    license = lib.licenses.asl20;
    mainProgram = "pyghidra-mcp";
  };
}
