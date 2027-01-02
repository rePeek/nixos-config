# Umbriel compositor and its Home Manager configuration.
{ inputs, ... }:
{
  flake.modules.nixos.umbriel =
    { pkgs, ... }:
    let
      packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      programs.umbriel = {
        enable = true;
        package = packages.umbriel;
        portalPackage = packages.xdg-desktop-portal-umbriel;
      };
    };

  flake.modules.homeManager.umbriel =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      toml = pkgs.formats.toml { };
      packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
      terminal = config.home.sessionVariables.TERMINAL or "ghostty";
      appearance = config.custom.desktop.appearance;
      animations = config.custom.desktop.animations.settings;
    in
    {
      options.custom.desktop.umbriel.outputs = lib.mkOption {
        type = lib.types.attrsOf toml.type;
        default = { };
        description = "Host-specific settings for Umbriel outputs.";
      };

      config = {
        home.sessionVariables.WINEDLLOVERRIDES = lib.mkDefault "winemenubuilder.exe=d";

        xdg.configFile."umbriel/config.toml".source = toml.generate "umbriel.toml" (
          {
            include.files = [ "${packages.pollen-session}/share/pollen-session/umbriel.toml" ];
            general.xwayland_native_resolution = true;
            output = config.custom.desktop.umbriel.outputs;

            appearance = {
              prefer_no_csd = true;
              title_bar.mode = "off";
              border_width = 0;
              outer_border_width = 0;
              corner_radius = appearance.radius;

              blur = {
                enabled = true;
                optimized = true;
                passes = 2;
                radius = 3;
                noise = 0.02;
                brightness = 0.9;
                contrast = 0.9;
                saturation = 1.1;
              };

              shadow.enabled = false;
            };

            layout = {
              mode = "scrolling";
              inherit (appearance) gap;
              scrolling = {
                default_extent_fraction = 0.5;
                center_underfull_strip = false;
              };
            };

            window_rule = [
              {
                match = {
                  app_id = "^org[.]telegram[.]desktop$";
                  initial_title = "^(媒体查看器|[Mm]edia [Vv]iewer)$";
                };
                default_floating = true;
                default_floating_size = {
                  width = 0.8;
                  height = 0.85;
                };
                windowed_fullscreen = true;
              }
            ];

            keybinds = {
              "Mod+Return" = "spawn ${terminal}";
              "Alt+Return" = "spawn ${terminal}";
              "Mod+Shift+E" = "spawn ${terminal} -e yazi";
              "Mod+B" = "spawn firefox";
              "Mod+D" = "spawn pollen-msg panel-toggle launcher";
              "Mod+Escape" = "session-lock";
              "Alt+Escape" = "session-lock";
              "Mod+Shift+Escape" = "spawn pollen-msg panel-toggle session";
              "Mod+Shift+S" = "screenshot-region";
              "Ctrl+Shift+S" = "screenshot-region";
              "Mod+Shift+Print" = "screenshot-window";
              "Mod+W" = "spawn pollen-msg wallpaper-next";
              "Mod+Shift+W" = "spawn pollen-msg wallpaper-previous";
            };
          }
          // animations
        );
      };
    };
}
