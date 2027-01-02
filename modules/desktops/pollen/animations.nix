# Umbriel animation timings and optional GLSL window effects.
_: {
  flake.modules.homeManager.pollen-animations =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.custom.desktop.animations;
      glslEnabled = cfg.enable && cfg.glsl;

      mkShader =
        name:
        pkgs.writeText "umbriel-${name}.glsl" (
          builtins.readFile (./shaders + "/common.glsl")
          + "\n"
          + builtins.readFile (./shaders + "/${name}.glsl")
        );

      mkPreset = name: {
        kind = "animation";
        shader = "${mkShader name}";
      };

      mkAnimation = effect: duration: curve: {
        enabled = true;
        inherit curve;
        duration_ms = duration;
        effect = if glslEnabled then effect else "";
      };
    in
    {
      options.custom.desktop.animations = {
        enable = lib.mkEnableOption "Umbriel desktop animations" // {
          default = true;
        };

        glsl = lib.mkEnableOption "GLSL window animations" // {
          default = true;
        };

        move = lib.mkEnableOption "GLSL window movement animation" // {
          default = true;
        };

        settings = lib.mkOption {
          type = lib.types.attrs;
          readOnly = true;
          internal = true;
          description = "Generated Umbriel animation settings.";
        };
      };

      config.custom.desktop.animations.settings = {
        animation = {
          enabled = cfg.enable;
          duration_ms = 180;
          curve = "ease_out_cubic";

          windows_in = mkAnimation "soft_open" 180 "ease_out_cubic";
          windows_out = mkAnimation "soft_close" 150 "ease_in_quad";
          windows_move = mkAnimation (if cfg.move then "soft_move" else "") 180 "ease_out_cubic";

          windows_resize = {
            enabled = true;
            duration_ms = 180;
            curve = "ease_out_cubic";
          };

          workspaces = {
            enabled = true;
            duration_ms = 220;
            curve = "ease_in_out_cubic";
          };

          overview = {
            enabled = true;
            duration_ms = 250;
            curve = "ease_out_cubic";
          };

          scratchpad = {
            enabled = true;
            duration_ms = 180;
            curve = "ease_out_cubic";
          };
        };
      }
      // lib.optionalAttrs glslEnabled {
        effects.preset = {
          soft_open = mkPreset "open";
          soft_close = mkPreset "close";
        }
        // lib.optionalAttrs cfg.move {
          soft_move = mkPreset "move";
        };
      };
    };
}
