{
  # Border colours are written to ~/.config/hypr/dms/colors.lua by
  # DankMaterialShell's matugen run, regenerated from the wallpaper on every
  # theme change; Hyprland's Lua path already covers ~/.config/hypr. pcall,
  # because the file only exists once DMS has run, and a fresh login without it
  # should get the default colours rather than a config error.
  wayland.windowManager.hyprland.extraConfig = ''
    pcall(require, "dms.colors")
  '';
}
