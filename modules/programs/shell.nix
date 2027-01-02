_: {
  flake.modules.homeManager.shell = {
    home = {
      shellAliases = import ./_shell-aliases.nix;
    };

    programs = {
      direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
