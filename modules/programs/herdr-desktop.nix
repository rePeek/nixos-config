# Desktop-side herdr package.
_: {
  flake.modules.nixos.herdr-desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.herdr-desktop ];
  };
}
