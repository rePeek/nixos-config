# General GUI defaults installed for every desktop Home Manager role.
_: {
  flake.modules.homeManager.desktop = { config, lib, ... }: {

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
  };
}
