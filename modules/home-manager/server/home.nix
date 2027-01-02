_: {
  flake.modules.homeManager.server = {
    home = {
      stateVersion = "26.11"; # Please read the comment before changing.
    };

    programs.home-manager.enable = true;
  };
}
