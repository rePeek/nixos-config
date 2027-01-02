# Desktop profile: server capabilities plus graphical desktop environment.
{ config, ... }:
let
  m = config.flake.modules;
in
{
  flake.modules.nixos.desktop = {
    imports = [
      m.nixos.server
      m.nixos.audio
      m.nixos.bluetooth
      m.nixos.desktop-base
      m.nixos.desktop-fonts
      m.nixos.desktop-users
      m.nixos.flatpak
      m.nixos.gaming
      m.nixos.graphics
      m.nixos.herdr-desktop
      m.nixos.input-method
      m.nixos.network
      m.nixos.nvidia
      m.nixos.wayland
    ];
  };

  flake.modules.nixos.desktop-home = {
    imports = [ m.nixos.home-manager ];

    home-manager.sharedModules = [ m.homeManager.desktop ];
  };

  flake.modules.homeManager.desktop = {
    imports = [
      m.homeManager.cli
      m.homeManager.desktop-defaults
      m.homeManager.documents
      m.homeManager.extra
      m.homeManager.firefox
      m.homeManager.flatpak
      m.homeManager.gaming
      m.homeManager.ghostty
      m.homeManager.media
      m.homeManager.nemo
      m.homeManager.office
    ];
  };
}
