# Gaming profile aggregate.
{ config, ... }:
let
  m = config.flake.modules;
in
{
  flake.modules.nixos.gaming = {
    imports = [ m.nixos.steam ];
  };

  flake.modules.homeManager.gaming = {
    imports = [ m.homeManager.cs2 ];
  };
}
