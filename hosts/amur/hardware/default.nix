# Reuse the machine hardware profile while keeping an independent disk layout.
{ inputs, ... }: {
  flake.modules.nixos.amur = { ... }: {
    imports = [
      (inputs.nixos-hardware + "/common/cpu/amd")
      (inputs.nixos-hardware + "/common/gpu/amd")
      (inputs.nixos-hardware + "/common/gpu/nvidia/ada-lovelace")
      inputs.nixos-hardware.nixosModules.common-pc-ssd

    ];

    hardware.enableRedistributableFirmware = true;
  };
}
