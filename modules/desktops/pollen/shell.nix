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
      appearance = config.custom.desktop.appearance;
    in
    {
      xdg.configFile."pollen/config.toml".source = toml.generate "pollen.toml" {
        shell = {
          corner_radius_scale = appearance.radius / 12.0;
          screen_corners = {
            enabled = true;
            size = appearance.radius + appearance.gap * 2;
          };
          material = {
            background_opacity = 1.0;
            outline_width = 0;
            shadow = true;
          };
        };

        bar = {
          order = [ "default" ];
          default = {
            position = "bottom";
            radius = appearance.radius + appearance.gap;
            concave_edge_corners = true;
            thickness = 44;
            margin_ends = 0;
            padding = 10;
            widget_spacing = 10;
            scale = 1.0;
            auto_hide = "on";
            auto_hide_reserve_space = true;
            show_on_workspace_switch = false;
            start = [
              "session"
              "workspaces"
              "media"
              "active_window"
            ];
            center = [
              "launcher"
              "theme_mode"
              "clipboard"
              "notifications"
              "bluetooth"
              "battery"
              "screenshot"
            ];
            end = [
              "privacy"
              "group:g1"
              "clock"
            ];
            group = [
              {
                id = "g1";
                accordion = false;
                background.enabled = false;
                members = [
                  "tray"
                  "brightness"
                  "volume"
                  "network"
                  "sysmon"
                ];
              }
            ];
          };
        };

        osd.kinds = {
          volume = false;
          media_volume = false;
          keyboard_layout = false;
        };

        widget.clock = {
          format = "%H:%M";
          vertical_format = "%H\n%M";
          tooltip_format = "%Y年%m月%d日 %A";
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
