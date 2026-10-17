# ghidrecomp: batch decompilation on top of PyGhidra. Only here as a
# dependency of pyghidra-mcp; not in nixpkgs.
{
  lib,
  python3Packages,
  fetchPypi,
}:
python3Packages.buildPythonPackage rec {
  pname = "ghidrecomp";
  version = "0.5.9";
  format = "wheel";

  src = fetchPypi {
    inherit pname version format;
    dist = "py3";
    python = "py3";
    hash = "sha256-mANcvcl/ryO9tRcONZztvTZ7y9Ketq06QIrUhGMtTGE=";
  };

  dependencies = [ python3Packages.pyghidra ];
  pythonImportsCheck = [ "ghidrecomp" ];

  meta = {
    description = "Python command-line Ghidra decompiler";
    homepage = "https://github.com/clearbluejar/ghidrecomp";
    license = lib.licenses.gpl3Only;
  };
}
