# Standalone Home Manager configuration for running inside Docker.
{ inputs, config, ... }:
let
  m = config.flake.modules.homeManager;
  system = "x86_64-linux";
  pkgs = import inputs.nixpkgs {
    inherit system;
    overlays = [ inputs.nixpi.overlays.default ];
  };
in
{
  flake.homeConfigurations.root = inputs.home-manager.lib.homeManagerConfiguration {
    inherit pkgs;

    modules = [
      inputs.stylix.homeModules.stylix
      m.cli
      m.root
    ];

    extraSpecialArgs = { inherit inputs; };
  };
}
