_: {
  flake.modules.homeManager.cli = {
    programs.carapace = {
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
    };
  };
}
