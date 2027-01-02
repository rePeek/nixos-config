# Pollen desktop profile combining system and Home Manager integration.
{ config, lib, ... }:
let
  m = config.flake.modules;
in
{
  flake.modules.nixos.desktop-pollen = {
    imports = [
      m.nixos.umbriel
      m.nixos.pollen-shell
      m.nixos.pollen-greeter
      m.nixos.pollen-theme
      m.nixos.avatar
    ];

    home-manager.sharedModules = [ m.homeManager.desktop-pollen ];

    custom = {
      desktop.theme = {
        enable = lib.mkDefault true;
        image = lib.mkDefault ../../../assets/wallpapers/a_woman_with_long_hair_wearing_sunglasses.png;
      };
      desktop.avatar.enable = lib.mkDefault true;
    };
  };

  flake.modules.homeManager.desktop-pollen = {
    imports = [
      m.homeManager.pollen-appearance
      m.homeManager.pollen-animations
      m.homeManager.umbriel
      m.homeManager.pollen-shell
      m.homeManager.wallpaper
    ];
  };
}
