_: {
  flake.modules.nixos.desktop = { lib, ... }: {
    config = {
      networking.networkmanager.enable = lib.mkDefault true;
    };
  };
}
