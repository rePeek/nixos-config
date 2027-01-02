{ inputs, ... }: {
  flake.modules.nixos.bengal = { ... }: {
    imports = [
      (inputs.nixos-hardware + "/common/cpu/intel/comet-lake")
      inputs.nixos-hardware.nixosModules.common-pc-ssd

    ];

    hardware.enableRedistributableFirmware = true;
  };
}
