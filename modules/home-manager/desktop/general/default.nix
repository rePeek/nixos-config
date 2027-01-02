# General GUI defaults installed for every desktop Home Manager role.
{
  config,
  lib,
  ...
}:
{
  imports = [
    ./browser.nix
    ./documents.nix
    ./files.nix
    ./flatpak.nix
    ./media.nix
    ./office.nix
    ./pollen.nix
    ./terminal.nix
    ./wallpaper.nix
  ];

  config = {
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
      desktop = config.home.homeDirectory;
      documents = null;
      download = config.home.homeDirectory + "/Downloads";
      music = null;
      pictures = config.home.homeDirectory + "/Pictures";
      publicShare = null;
      templates = null;
      videos = null;
    };

    xdg.configFile."mimeapps.list".force = lib.mkDefault true;
    xdg.mimeApps.enable = lib.mkDefault true;
  };
}
