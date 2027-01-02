{ inputs, ... }: {
  flake.modules.nixos.desktop =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      cfg = config.custom.desktop.gaming;
      inherit (inputs) nix-gaming;
    in
    {
      imports = [
        nix-gaming.nixosModules.pipewireLowLatency
        nix-gaming.nixosModules.platformOptimizations
      ];

      options.custom.desktop.gaming = {
        enable = lib.mkEnableOption "Install Game Suite(steam, lutris, etc)";
      };

      config = lib.mkIf cfg.enable {
        # ==========================================================================
        # Gaming on Linux
        #
        #   <https://www.protondb.com/> can give you an idea what works where and how.
        #   Begineer Guide: <https://www.reddit.com/r/linux_gaming/wiki/faq/>
        # ==========================================================================

        # Games installed by Steam works fine on NixOS, no other configuration needed.
        # https://github.com/NixOS/nixpkgs/blob/master/doc/packages/steam.section.md
        hardware.xpadneo.enable = true;

        programs.steam = {
          # Some location that should be persistent:
          #   ~/.local/share/Steam - The default Steam install location
          #   ~/.local/share/Steam/steamapps/common - The default Game install location
          #   ~/.steam/root        - A symlink to ~/.local/share/Steam
          #   ~/.steam             - Some Symlinks & user info
          enable = true;
          # https://github.com/ValveSoftware/gamescope
          # Run a GameScope driven Steam session from your display-manager
          # fix resolution upscaling and stretched aspect ratios
          gamescopeSession.enable = true;
          # https://github.com/Winetricks/winetricks
          # Whether to enable protontricks, a simple wrapper for running Winetricks commands for Proton-enabled games.
          protontricks.enable = true;
          # Steam's 32-bit runtime tries to preload the 64-bit extest library on
          # Wayland, which can make the client updater exit during startup.
          extest.enable = false;
          package = pkgs.steam.override {
            extraArgs = "-language schinese";
          };
          extraPackages = [
            pkgs.mangohud
          ];
          fontPackages = [
            pkgs.wqy_zenhei # Need by steam for Chinese
          ];
        };

        # see https://github.com/fufexan/nix-gaming/#pipewire-low-latency
        services.pipewire.lowLatency.enable = true;
        services.udev.packages = with pkgs; [
          game-devices-udev-rules
        ];
        programs.steam.platformOptimizations.enable = true;
        # Optimise Linux system performance on demand
        # https://github.com/FeralInteractive/GameMode
        # https://wiki.archlinux.org/title/Gamemode
        #
        # Usage:
        #   1. For games/launchers which integrate GameMode support:
        #      https://github.com/FeralInteractive/GameMode#apps-with-gamemode-integration
        #      simply running the game will automatically activate GameMode.
        programs.gamemode.enable = true;
      };
    };
}
