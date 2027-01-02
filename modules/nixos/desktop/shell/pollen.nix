# Pollen desktop session and its greetd entry point.
{ inputs, ... }: {
  flake.modules.nixos.desktop =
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
      programs.umbriel = {
        enable = true;
        package = packages.umbriel;
        portalPackage = packages.xdg-desktop-portal-umbriel;
      };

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
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd ${lib.getExe packages.pollen-session}";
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

      programs.gamemode.settings.custom = lib.mkIf config.custom.desktop.gaming.enable {
        start = "${packages.pollen-desktop}/bin/pollen-msg caffeine-enable";
        end = "${packages.pollen-desktop}/bin/pollen-msg caffeine-disable";
      };
    };
}
