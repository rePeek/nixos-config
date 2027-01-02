# Core NixOS profile shared by every managed host.
_: {
  flake.modules.nixos.core = { lib, ... }: {

    custom.core.tailscale.enable = lib.mkDefault true;

    system.stateVersion = "25.11"; # Did you read the comment?
  };
}
