# REA (Reverse Engineer Anything): an MCP server and CLI that drives native
# analysis engines -- here the palette's Ghidra with extensions, Rizin and GNU
# objdump -- and static JavaScript/.NET/APK inspection.
#
# Upstream installs with `npx rea-agents setup`, which writes mcpServers.rea
# into ~/.claude.json and a skill into ~/.claude/skills. The palette never runs
# setup: the package carries the same pieces and re-init puts them in a
# project (.mcp.json and .claude/skills), so nothing is global.
#
# The npm tarball ships no lockfile; ./package-lock.json was generated from its
# package.json with devDependencies and optionalDependencies removed (the only
# optional one is frida, for live instrumentation, whose install script
# downloads binaries). REA reports that capability as unavailable without it.
{
  lib,
  buildNpmPackage,
  fetchurl,
  jq,
  makeWrapper,
  autoPatchelfHook,
  stdenv,
  nodejs,
  procps,
  binutils,
  rizin,
  ghidra-re,
}:
buildNpmPackage (finalAttrs: {
  pname = "rea";
  version = "6.5.0";

  src = fetchurl {
    url = "https://registry.npmjs.org/rea-agents/-/rea-agents-${finalAttrs.version}.tgz";
    hash = "sha512-C6BG7LyrAdR74mSjertM6PrxJkcNZ2bfQNOJornPo9erDEp2tyPRVYPnV5Yodr+1RqewCQla68WulXlVnveD+A==";
  };

  inherit nodejs;
  npmDepsHash = "sha256-eVR13/QlwI7zbgDa9Wo/AcKmwvRwsKY2QJZoCfiQrwA=";

  # The lockfile was generated from exactly this reduced package.json.
  postPatch = ''
    ${lib.getExe jq} 'del(.devDependencies) | del(.scripts.prepare) | del(.scripts.prepack) | del(.optionalDependencies)' \
      package.json > package.json.new
    mv package.json.new package.json
    cp ${./package-lock.json} package-lock.json
  '';

  # dist/ is already built in the tarball.
  dontNpmBuild = true;
  npmFlags = [ "--ignore-scripts" ];

  # node-pty's prebuilt addon links libstdc++.
  nativeBuildInputs = [
    makeWrapper
    autoPatchelfHook
  ];
  buildInputs = [ stdenv.cc.cc.lib ];
  autoPatchelfIgnoreMissingDeps = [
    "libc.musl-x86_64.so.1"
    "libc.musl-aarch64.so.1"
  ];

  # Defaults only: a caller's own GHIDRA_INSTALL_DIR or REA_* setting wins.
  # ps is for REA's process-ownership checks before it launches Ghidra.
  postFixup = ''
    for bin in $out/bin/rea $out/bin/rea-agents; do
      wrapProgram $bin \
        --prefix PATH : ${lib.makeBinPath [ procps ]} \
        ${ghidra-re.wrapperArgs} \
        --set-default REA_RIZIN_COMMAND ${lib.getExe rizin} \
        --set-default REA_OBJDUMP_COMMAND ${binutils}/bin/objdump
    done

    mkdir -p $out/share/rea
    ln -s $out/lib/node_modules/rea-agents/skills $out/share/rea/skills
  '';

  meta = {
    description = "Reverse Engineer Anything: MCP server for native, JavaScript and managed-code analysis";
    homepage = "https://github.com/morluto/rea";
    license = lib.licenses.mit;
    mainProgram = "rea";
  };
})
