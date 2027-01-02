# Shared NixOS-side Home Manager integration.
{ inputs, config, ... }:
let
  m = config.flake.modules.homeManager;
in
{
  flake.modules.nixos.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bkp";

      sharedModules = [
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
        m.server
        m.desktop
      ];

      extraSpecialArgs = { inherit inputs; };
    };
  };
}
