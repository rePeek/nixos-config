{ inputs, ... }: {
  flake.modules.nixos.sumatran = { ... }: {
    imports = [
      (inputs.nixos-hardware + "/common/cpu/intel/jasper-lake")
      inputs.nixos-hardware.nixosModules.common-pc-ssd

    ];

    hardware.enableRedistributableFirmware = true;
  };
}
