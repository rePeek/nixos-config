# Shared Home Manager defaults for desktop roles.
_: {
  flake.modules.homeManager.desktop-defaults = { config, lib, ... }: {
    config = {
      home = {
        pointerCursor.enable = lib.mkDefault true;

        activation.migrateKvantumBase16Theme = lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
          themeDir="${config.xdg.configHome}/Kvantum/Base16Kvantum"

          if [ -L "$themeDir" ]; then
            target="$(readlink "$themeDir")"
            if [[ "$target" == /nix/store/*-home-manager-files/.config/Kvantum/Base16Kvantum ]]; then
              run rm "$themeDir"
            fi
          fi
        '';
      };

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
