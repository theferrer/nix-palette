# r2mcp: radare2's own MCP server (stdio), built against the nixpkgs radare2.
{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  radare2,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "r2mcp";
  version = "1.9.0";

  src = fetchFromGitHub {
    owner = "radareorg";
    repo = "radare2-mcp";
    tag = finalAttrs.version;
    hash = "sha256-NMqp03awFNjNa2DdZCj6/TrnK5e/fjquyL/hC51JCyU=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
  ];
  buildInputs = [ radare2 ];

  meta = {
    description = "MCP server for radare2";
    homepage = "https://github.com/radareorg/radare2-mcp";
    license = lib.licenses.mit;
    mainProgram = "r2mcp";
    platforms = lib.platforms.unix;
  };
})
