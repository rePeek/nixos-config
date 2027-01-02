# Desktop-independent Wayland portal defaults.
_: {
  flake.modules.nixos.wayland = { pkgs, ... }: {
    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    };
  };
}
