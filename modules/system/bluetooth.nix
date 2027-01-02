_: {
  flake.modules.nixos.bluetooth = { lib, ... }: {
    config = {
      hardware.bluetooth.enable = lib.mkDefault true;
      hardware.bluetooth.powerOnBoot = lib.mkDefault true;
    };
  };
}
