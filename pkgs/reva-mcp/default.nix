# ReVa's headless MCP server (`mcp-reva`, stdio): starts Ghidra through
# PyGhidra with the ReVa extension loaded, on a random loopback port, and keeps
# an ephemeral project per session. No GUI needed; the GUI flavour is the ReVa
# plugin inside ghidra-re.
{
  lib,
  python3Packages,
  fetchPypi,
  makeWrapper,
  ghidra-re,
}:
python3Packages.buildPythonApplication rec {
  pname = "reverse-engineering-assistant";
  version = "7.3.1";
  format = "wheel";

  src = fetchPypi {
    pname = "reverse_engineering_assistant";
    inherit version format;
    dist = "py3";
    python = "py3";
    hash = "sha256-TsxbWman1XYv6UbSHvtvsuYt3qzAvThaY2q+dSyrbd4=";
  };

  dependencies = with python3Packages; [
    pyghidra
    mcp
    httpx
    httpx-sse
  ];
  nativeBuildInputs = [ makeWrapper ];

  postFixup = ''
    wrapProgram $out/bin/mcp-reva ${ghidra-re.wrapperArgs}
  '';

  pythonImportsCheck = [ "reva_cli" ];

  meta = {
    description = "ReVa's headless MCP server for Ghidra";
    homepage = "https://github.com/cyberkaida/reverse-engineering-assistant";
    license = lib.licenses.asl20;
    mainProgram = "mcp-reva";
  };
}
