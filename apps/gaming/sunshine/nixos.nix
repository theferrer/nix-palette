{
  config,
  lib,
  pkgs,
  canvasLib,
  ...
}:
lib.mkIf (canvasLib.isActive config "sunshine") {
  services.sunshine = {
    enable = true;
    package = lib.mkDefault (pkgs.sunshine.override { cudaSupport = false; });
    openFirewall = lib.mkDefault true;
    capSysAdmin = lib.mkDefault true;
    # Left to probe, Sunshine also tries the XDG portal at startup, which pops
    # the compositor's screen-share picker on every login. KMS grabs need only
    # the CAP_SYS_ADMIN above and also see fullscreen games.
    settings.capture = lib.mkDefault "kms";
  };
}
