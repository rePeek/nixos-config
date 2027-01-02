# Enable Flatpak system-wide infrastructure.
# User-level Flatpak applications are managed by Home Manager via nix-flatpak.
_: {
  flake.modules.nixos.desktop = {
    services.flatpak.enable = true;
  };
}
