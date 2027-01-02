_: {
  flake.modules.homeManager.server = { pkgs, ... }: {
    programs = {
      diff-so-fancy.enable = true;
      git = {
        enable = true;
        settings = {
          core.editor = "nvim";
          pull.rebase = true;
        };
      };

      lazygit = {
        enable = true;
        # Wrap lazygit to force legacy keyboard protocol in Ghostty,
        # fixing <esc> not working in sub-views (kitty keyboard protocol issue)
        package = pkgs.symlinkJoin {
          name = "lazygit";
          paths = [ pkgs.lazygit ];
          buildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/lazygit \
              --set TCELL_KEYBOARD_PROTOCOL legacy
          '';
          meta.mainProgram = "lazygit";
        };
        settings = {
          git = {
            overrideGpg = true;
            fetchAll = false;
          };
        };
      };
    };

    home.shellAliases = {
      lg = "lazygit";

      gfu = "git fetch upstream";
      gfo = "git fetch origin";
    };

    home = {
      packages = with pkgs; [
        gh
        gh-dash
        git-filter-repo

        git-repo
        git-lfs
      ];
    };
  };
}
