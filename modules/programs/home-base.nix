_: {
  flake.modules.homeManager.home-base = {
    home = {
      stateVersion = "26.11"; # Please read the comment before changing.
    };

    programs.home-manager.enable = true;
  };
}
