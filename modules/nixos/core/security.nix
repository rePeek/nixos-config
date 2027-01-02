_: {
  flake.modules.nixos.core = { lib, ... }: {
    security.sudo = {
      enable = true;
      wheelNeedsPassword = lib.mkDefault true;
    };
    security.polkit.enable = true;
  };
}
