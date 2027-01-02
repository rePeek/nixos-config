{ config, inputs, ... }:
let
  nixosModules = config.flake.modules.nixos;
  homeManagerModules = config.flake.modules.homeManager;
in
{
  flake.nixosConfigurations.bengal = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      inputs.disko.nixosModules.disko
      nixosModules.core
      nixosModules.home-manager
      nixosModules.server
      nixosModules.desktop
      nixosModules.bengal
    ];
  };

  flake.modules.nixos.bengal = { pkgs, ... }: {
    networking.hostName = "bengal";

    custom = {
      boot.mode = "uefi";

      users = {
        enabled = [ "asen" ];
        asen = {
          extraGroups = [
            "networkmanager"
            "wheel"
            "docker"
          ];
        };
      };

      core = {
        kernel.cachyos = {
          enable = true;
          package = pkgs.cachyosKernels.linuxPackages-cachyos-latest-x86_64-v3;
        };
      };

      server = {
        agenix.enable = true;
        fhs.enable = true;
        mihomo.enable = true;
        cpa.enable = true;
        virtualization = {
          docker = true;
          qemuUserAarch64 = true;
        };
      };
    };

    home-manager.users.asen = {
      imports = [ homeManagerModules.asen ];

      custom.desktop.umbriel.outputs.DP-1 = {
        scale = 1.25;
        transform = "180";
      };
    };

    security.sudo.wheelNeedsPassword = false;
  };
}
