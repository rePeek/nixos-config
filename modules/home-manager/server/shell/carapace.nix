_: {
  flake.modules.homeManager.server = {
    programs.carapace = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
    };
  };
}
