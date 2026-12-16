# LX/LE loader for Ghidra: imports Linear Executables -- OS/2 LX, DOS/4G(W)
# and DOS/16M LE, VxDs -- which Ghidra cannot load on its own. Built from
# source against the nixpkgs Ghidra. Past the v12.0.1 tag for the compiler
# spec fix Ghidra 12.1.2 and later need.
{
  lib,
  fetchFromGitHub,
  ghidra,
}:
ghidra.buildGhidraExtension {
  pname = "ghidra-lx-loader";
  version = "12.0.1-unstable-2026-08-29";

  src = fetchFromGitHub {
    owner = "yetmorecode";
    repo = "ghidra-lx-loader";
    rev = "60bae5199fdada5b3b825741a94bfbbe04cb7a5f";
    hash = "sha256-izIH/pizr/Kf4xsSp5YDxPEYjrLNPDRtYmPD0rXxT2k=";
  };

  # Ghidra 12.2 dropped ghidra.app.util.bin.format.Writeable. DOSHeader only
  # implements it for a write() the loader never calls, so it keeps the method
  # and loses the interface.
  postPatch = ''
    f=src/main/java/yetmorecode/ghidra/format/lx/model/DOSHeader.java
    substituteInPlace "$f" \
      --replace-fail 'import ghidra.app.util.bin.format.Writeable;' "" \
      --replace-fail 'implements StructConverter, Writeable' 'implements StructConverter'
    sed -i '/Writeable#write/,/public void write(RandomAccessFile/{/@Override/d}' "$f"
  '';

  meta = {
    description = "Ghidra loader for Linear Executable (LE/LX) files, including DOS/4GW";
    homepage = "https://github.com/yetmorecode/ghidra-lx-loader";
    license = lib.licenses.asl20;
  };
}
