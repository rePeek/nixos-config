# Server NixOS profile: core plus reusable services.
{ config, ... }:
let
  m = config.flake.modules.nixos;
in
{
  flake.modules.nixos.server = {
    imports = [
      m.core
      m.agenix
      m.bili-sync
      m.cpa
      m.fhs
      m.herdr-core
      m.mihomo
      m.pi
      m.virtualization
    ];
  };
}
