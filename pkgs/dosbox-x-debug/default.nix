# DOSBox-X with its built-in debugger (breakpoints, memory, disassembly; open it
# with Alt+Pause or start with -debug). The nixpkgs build leaves it out.
{ dosbox-x }:
dosbox-x.overrideAttrs (old: {
  pname = "dosbox-x-debug";
  configureFlags = (old.configureFlags or [ ]) ++ [ "--enable-debug=heavy" ];
})
