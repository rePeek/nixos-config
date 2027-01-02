_: {
  flake.modules.homeManager.server = {
    home = {
      shellAliases = import ./_aliases.nix;
    };

    programs = {
      direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
