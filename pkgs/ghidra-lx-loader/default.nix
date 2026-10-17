# LX/LE loader for Ghidra: imports Linear Executables -- OS/2 LX, DOS/4G(W)
# and DOS/16M LE, VxDs -- which Ghidra cannot load on its own. Built from
# source against the nixpkgs Ghidra; the tag targets 12.0.1 but the loader API
# it uses is unchanged in 12.1.
{
  lib,
  fetchFromGitHub,
  ghidra,
}:
ghidra.buildGhidraExtension (finalAttrs: {
  pname = "ghidra-lx-loader";
  version = "12.0.1";

  src = fetchFromGitHub {
    owner = "yetmorecode";
    repo = "ghidra-lx-loader";
    tag = "v${finalAttrs.version}";
    hash = "sha256-wNMK6ZHUqIc81Ah+xsYlvHwWjVyUu1GDGqTOu8hiPJw=";
  };

  meta = {
    description = "Ghidra loader for Linear Executable (LE/LX) files, including DOS/4GW";
    homepage = "https://github.com/yetmorecode/ghidra-lx-loader";
    license = lib.licenses.asl20;
  };
})
