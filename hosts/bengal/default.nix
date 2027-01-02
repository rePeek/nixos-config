{
  pkgs,
  ...
}:

{
  networking.hostName = "bengal";

  imports = [
    ./hardware
    ./network.nix

    ../../modules/nixos/desktop
  ];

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

    home.users.asen.desktop.umbriel.outputs.DP-1 = {
      scale = 1.25;
      transform = "180";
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

  security.sudo.wheelNeedsPassword = false;
}
