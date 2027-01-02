# Pollen session environment and Home Manager configuration.
{ inputs, ... }:
{
  flake.modules.nixos.pollen-shell =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      environment.systemPackages = with packages; [
        pollen-session
        pollen-desktop
        pollen-settings
        pollen-greeter # Lock screen, not the display manager.
        luciole
        pollen-calc
      ];

      services.displayManager = {
        defaultSession = lib.mkDefault "pollen";
        sessionPackages = [ packages.pollen-session ];
      };

      systemd.packages = [ packages.pollen-session ];

      services.udisks2.enable = true;
      services.upower.enable = true;

      xdg.portal = {
        configPackages = [ packages.pollen-session ];
        extraPortals = [
          packages.pollen-desktop
          packages.luciole
        ];
      };

      programs.gamemode.settings.custom = lib.mkIf config.programs.gamemode.enable {
        start = "${packages.pollen-desktop}/bin/pollen-msg caffeine-enable";
        end = "${packages.pollen-desktop}/bin/pollen-msg caffeine-disable";
      };
    };

  flake.modules.homeManager.pollen-shell =
    {
      config,
      pkgs,
      ...
    }:
    let
      toml = pkgs.formats.toml { };
    in
    {
      xdg.configFile."pollen/config.toml".source = toml.generate "pollen.toml" {
        bar = {
          order = [ "default" ];
          default = {
            position = "top";
            margin_ends = "5%";
            widget_spacing = 10;
            start = [
              "workspaces"
              "active_window"
            ];
            end = [
              "tray"
              "privacy"
              "notifications"
              "network"
              "volume"
              "battery"
              "control-center"
            ];
          };
        };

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
}
