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
      };
    };
}
