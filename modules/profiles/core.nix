# Core NixOS profile shared by every managed host.
{ config, lib, ... }:
let
  m = config.flake.modules.nixos;
in
{
  flake.modules.nixos.core = {
    imports = [
      m.boot
      m.diagnostics
      m.fonts
      m.locale
      m.cachyos
      m.nix
      m.packages
      m.power
      m.security
      m.ssh
      m.system
      m.tailscale
      m.users
    ];

    custom.core.tailscale.enable = lib.mkDefault true;

    system.stateVersion = "25.11"; # Did you read the comment?
  };
}
