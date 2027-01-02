# Desktop NixOS profile: server plus graphical desktop capabilities.
{ config, ... }:
let
  m = config.flake.modules.nixos;
in
{
  flake.modules.nixos.desktop = {
    imports = [
      m.server
      m.audio
      m.bluetooth
      m.desktop-base
      m.desktop-fonts
      m.desktop-users
      m.flatpak
      m.gaming
      m.graphics
      m.herdr-desktop
      m.input-method
      m.network
      m.nvidia
      m.wayland
    ];
  };
}
