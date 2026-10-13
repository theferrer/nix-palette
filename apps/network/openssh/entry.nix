{
  # The client ships with the OS on both NixOS and macOS; this entry only
  # carries its configuration.
  package = null;
  description = "SSH client configuration (connection reuse, safe defaults).";
  homeModule = ./home;
}
