# Start each user's Herdr core through its upstream-managed systemd services.
_: {
  flake.modules.nixos.herdr-core =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      environment.systemPackages = [ pkgs.herdr-core ];

      # Keep configured users' cores available from boot, including without a login.
      users.users = lib.genAttrs config.custom.users.enabled (_: {
        linger = true;
      });

      systemd.user.services.herdr-core = {
        description = "Start Herdr core";
        wantedBy = [ "default.target" ];
        # The core passes this PATH to terminals. NixOS's default service PATH
        # contains only service tools, not system or Home Manager user packages.
        environment.PATH = lib.mkForce (
          lib.concatStringsSep ":" [
            "/run/wrappers/bin"
            "%h/.local/bin"
            "%h/.nix-profile/bin"
            "/nix/profile/bin"
            "%h/.local/state/nix/profile/bin"
            "/etc/profiles/per-user/%u/bin"
            "/nix/var/nix/profiles/default/bin"
            "/run/current-system/sw/bin"
            "${pkgs.systemd}/bin"
          ]
        );
        # `server start` launches the core and its terminal holders in separate
        # upstream-managed user units; it is not a foreground daemon command.
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
          ExecStart = "${pkgs.herdr-core}/bin/hc server start";
          ExecStop = "${pkgs.herdr-core}/bin/hc server stop";
          WorkingDirectory = "%h";
        };
      };
    };
}
