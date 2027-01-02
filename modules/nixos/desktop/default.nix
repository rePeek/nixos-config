_: {
  flake.modules.nixos.desktop = { lib, pkgs, ... }: {

    config = {
      environment.systemPackages = [ pkgs.herdr-desktop ];

      custom = {
        desktop = {
          theme = {
            enable = lib.mkDefault true;
            image = lib.mkDefault ../../../assets/wallpapers/a_woman_with_long_hair_wearing_sunglasses.png;
          };
          avatar.enable = lib.mkDefault true;
        };
      };
    };
  };
}
