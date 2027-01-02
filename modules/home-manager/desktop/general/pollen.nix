# Pollen defaults; the desktop can save user overrides separately.
{ inputs, ... }: {
  flake.modules.homeManager.desktop =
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
    in
    {
      options.custom.desktop.umbriel.outputs = lib.mkOption {
        type = lib.types.attrsOf toml.type;
        default = { };
        description = "Host-specific settings for Umbriel outputs.";
      };

      config = {
        home.sessionVariables.WINEDLLOVERRIDES = lib.mkDefault "winemenubuilder.exe=d";

        xdg.configFile."umbriel/config.toml".source = toml.generate "umbriel.toml" {
          include.files = [ "${packages.pollen-session}/share/pollen-session/umbriel.toml" ];
          general.xwayland_native_resolution = true;
          output = config.custom.desktop.umbriel.outputs;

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
        };

        xdg.configFile."pollen/config.toml".source = toml.generate "pollen.toml" {
          idle.behavior = {
            lock = {
              enabled = true;
              timeout = 300;
            };
            screen-off = {
              enabled = true;
              timeout = 330;
              locked_timeout = 30;
            };
          };
          wallpaper = {
            directory = "${config.home.homeDirectory}/${config.custom.desktop.defaults.wallpaper.collectionDirectory}";
            automation = {
              enabled = true;
              order = "random";
              # Pollen has no startup-only mode; use its maximum interval.
              interval_seconds = 86400;
            };
          };
        };
      };
    };
}
