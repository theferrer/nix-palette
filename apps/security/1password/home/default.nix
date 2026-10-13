# 1Password as the SSH agent and the git commit signer. Which key signs is the
# host's to say (programs.git.signing.key); this only wires the mechanism.
{ config, pkgs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;

  # Where the 1Password app puts its agent socket. The macOS path has a space
  # in it, which SSH_AUTH_SOCK tolerates but ssh_config needs quoted.
  agentSock =
    if isDarwin then
      "${config.home.homeDirectory}/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    else
      "${config.home.homeDirectory}/.1password/agent.sock";

  opSshSign =
    if isDarwin then
      "/Applications/1Password.app/Contents/MacOS/op-ssh-sign"
    else
      "/run/current-system/sw/bin/op-ssh-sign";
in
{
  home.sessionVariables.SSH_AUTH_SOCK = agentSock;

  programs.ssh.settings."*".IdentityAgent =
    if isDarwin then ''"${agentSock}"'' else "~/.1password/agent.sock";

  programs.git.settings = {
    gpg.format = "ssh";
    "gpg \"ssh\"".program = opSshSign;
  };
}
