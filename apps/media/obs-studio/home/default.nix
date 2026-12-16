{ lib, pkgs, ... }:
{
  programs.obs-studio = {
    enable = true;
    # Wayland capture, PipeWire audio and the background filter are Linux
    # plugins; on macOS OBS runs with its built-in sources.
    plugins = lib.optionals pkgs.stdenv.hostPlatform.isLinux (
      with pkgs.obs-studio-plugins;
      [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
      ]
    );
  };
}
