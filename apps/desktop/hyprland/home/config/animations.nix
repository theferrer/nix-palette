{ lib, ... }:
let
  inherit (import ./lua.nix { inherit lib; }) curve;

  anim =
    leaf: speed: bezier: style:
    {
      inherit leaf speed bezier;
      enabled = true;
    }
    // lib.optionalAttrs (style != null) { inherit style; };
in
{
  wayland.windowManager.hyprland.settings = {
    config.animations.enabled = true;

    curve = [
      (curve "smoothOut"
        [ 0.36 0 ]
        [
          0.66
          (-0.56)
        ]
      )
      (curve "smoothIn" [ 0.25 1 ] [ 0.5 1 ])
      (curve "overshot" [ 0.4 0.8 ] [ 0.2 1.2 ])
      (curve "softAcDecel" [ 0.26 0.26 ] [ 0.15 1 ])
      (curve "md2" [ 0.4 0 ] [ 0.2 1 ])
    ];

    animation = [
      (anim "windowsIn" 4 "md2" "popin 85%")
      (anim "windowsOut" 4 "smoothOut" "popin 85%")
      (anim "windowsMove" 4 "softAcDecel" "slide")

      (anim "layersIn" 3 "md2" "slide")
      (anim "layersOut" 3 "smoothOut" "slide")

      (anim "fadeIn" 4 "smoothIn" null)
      (anim "fadeOut" 4 "smoothOut" null)
      (anim "fadeSwitch" 4 "softAcDecel" null)
      (anim "fadeShadow" 4 "softAcDecel" null)
      (anim "fadeDim" 4 "softAcDecel" null)
      (anim "fadeLayersIn" 3 "smoothIn" null)
      (anim "fadeLayersOut" 3 "smoothOut" null)

      (anim "border" 10 "softAcDecel" null)
      # borderangle stays off. It only animates gradient borders, and the
      # theme sets col.active_border to a solid colour, so it renders
      # nothing -- while still repainting every frame forever. Measured on
      # an idle desktop: 13% of a core in Hyprland plus 9% in the i915
      # kworker. It also keeps the display engine awake, which blocks PSR,
      # FBC and the package C-states from ever engaging.
      {
        leaf = "borderangle";
        enabled = false;
      }

      (anim "workspaces" 4 "overshot" "slide")
      (anim "specialWorkspace" 4 "md2" "slidevert")

      (anim "monitorAdded" 3 "smoothIn" null)
    ];
  };
}
