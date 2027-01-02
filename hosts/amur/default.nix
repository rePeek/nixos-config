# NixOS configuration for amur.
{ config, inputs, ... }:
let
  nixosModules = config.flake.modules.nixos;
  homeManagerModules = config.flake.modules.homeManager;
in
{
  flake.nixosConfigurations.amur = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      inputs.disko.nixosModules.disko
      inputs.leigod.nixosModules.default
      nixosModules.home-manager
      nixosModules.desktop
      nixosModules.desktop-pollen
      nixosModules.amur
    ];
  };

  flake.modules.nixos.amur = { lib, pkgs, ... }: {
    networking.hostName = "amur";

    custom = {
      boot.mode = "uefi";

      users = {
        enabled = [ "asen" ];
        asen.extraGroups = [
          "networkmanager"
          "wheel"
          "libvirtd"
          "docker"
        ];
      };

      core.kernel.cachyos = {
        enable = true;
        package = pkgs.cachyosKernels.linuxPackages-cachyos-latest-zen4;
      };

      server = {
        fhs.enable = true;
        agenix.enable = true;
        bili-sync = {
          enable = true;
          user = "asen";
          downloadDirectory = "/home/asen/Downloads/bili-sync";
          downloadOwner = "asen";
          downloadGroup = "users";
        };

        virtualization = {
          docker = true;
          libvirtd = {
            enable = true;
            kvm.cpu = "amd";
          };
        };
      };

      desktop = {
        nvidia.compute.enable = true;
        nvidia.driver.enable = true;
        gaming.enable = true;
      };
    };

    home-manager = {
      sharedModules = [ homeManagerModules.desktop-pollen ];

      users.asen = {
        imports = [ homeManagerModules.asen ];

        home.packages = with pkgs; [
          blender
          libva-utils
          mesa-demos
          vulkan-tools
          tdl
        ];

        custom.desktop.extra.enable = true;
        custom.desktop.cs2.enable = true;

        custom.desktop.umbriel.outputs.DP-2 = {
          mode = "2560x1440@239.99";
          scale = 1.25;
        };
      };
    };

    services.leigod-plugin = {
      enable = false;
      physicalInterface = "wlp14s0";
    };

    systemd.services = {
      # Keep Mihomo as the default network mode and start Leigod only on demand.
      leigod-plugin = {
        wantedBy = lib.mkForce [ ];
        conflicts = [ "mihomo.service" ];
        after = [ "mihomo.service" ];
      };

      mihomo.conflicts = [ "leigod-plugin.service" ];
    };
  };
}
