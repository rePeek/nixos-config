# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, inputs, ... }:
let
  nixosModules = config.flake.modules.nixos;
in
{
  flake.nixosConfigurations.sumatran = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      inputs.disko.nixosModules.disko
      nixosModules.core
      nixosModules.server
      nixosModules.sumatran
    ];
  };

  flake.modules.nixos.sumatran =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      networking.hostName = "sumatran";

      custom = {
        boot.mode = "uefi";

        server = {
          agenix.enable = true;
          fhs.enable = true;
          bili-sync = {
            enable = true;
            downloadDirectory = "/srv/media/download-bilibili";
            downloadGroup = "media";
          };
          mihomo = {
            enable = true;
            directUdpSourceCidrs = [ "192.168.50.134/32" ];
          };
          # cpa.enable = true;

          virtualization = {
            docker = true;
          };
        };

        # core.tailscale = {
        #   advertiseExitNode = true;
        # };
      };

      security.sudo.wheelNeedsPassword = false;

      environment.systemPackages = [ pkgs.tdl ];

      services.openssh.settings.PermitRootLogin = lib.mkForce "prohibit-password";
      users.users.root.openssh.authorizedKeys.keys = config.custom.ssh.sharedAuthorizedKeys;
    };
}
