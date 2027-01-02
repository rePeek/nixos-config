_: {
  flake.modules.nixos.network = { lib, ... }: {
    config = {
      networking.networkmanager.enable = lib.mkDefault true;
    };
  };
}
