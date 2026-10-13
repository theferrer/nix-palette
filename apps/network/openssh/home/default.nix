{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        StrictHostKeyChecking = "ask";
        SendEnv = "LANG LC_*";
        ForwardAgent = "no";
        ForwardX11 = "no";
        ForwardX11Trusted = "no";
        HashKnownHosts = "yes";
        Compression = "yes";

        # Reuse one connection per host. Repeat ssh calls stop paying for a
        # handshake each time, which is what makes piping something over an
        # ad-hoc `ssh host cat > file` feel instant rather than laggy.
        ControlMaster = "auto";
        ControlPath = "~/.ssh/control-%r@%h:%p";
        ControlPersist = "10m";
      };

      "aur.archlinux.org".User = "aur";
      "github.com".User = "git";
      "gitlab.com".User = "git";
    };
  };
}
