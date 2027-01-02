{
  description = "Asen's NixOS flake";
  inputs = {
    self.submodules = true;

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";

    import-tree.url = "github:vic/import-tree";

    nixpi = {
      url = "path:./components/nixpi";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "git+https://github.com/NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.tinted-schemes.follows = "tinted-schemes";
    };

    tinted-schemes = {
      url = "github:tinted-theming/schemes";
      flake = false;
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
    };

    pollen = {
      url = "github:noctalia-dev/pollen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-gaming = {
      url = "github:fufexan/nix-gaming";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llm-agents.url = "github:numtide/llm-agents.nix";

    agenix.url = "github:ryantm/agenix";

    leigod.url = "github:rePeek/leigod-plugin-linux";

    bili-sync = {
      url = "github:rePeek/bili-sync";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.7.0";

    nvim = {
      url = "path:./components/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { config, ... }:
      let
        system = "x86_64-linux";
        pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = [ inputs.nixpi.overlays.default ];
        };
        preCommitCheck = inputs.git-hooks.lib.${system}.run {
          src = ./.;
          hooks = {
            nixfmt.enable = true;
            statix.enable = true;
            deadnix.enable = true;
          };
        };
      in
      {
        imports = [
          inputs.flake-parts.flakeModules.modules
          (inputs.import-tree ./modules)
          (inputs.import-tree ./hosts)
        ];

        systems = [ system ];

        flake = {
          checks.${system} = {
            pre-commit-check = preCommitCheck;
            amur = config.flake.nixosConfigurations.amur.config.system.build.toplevel;
            bengal = config.flake.nixosConfigurations.bengal.config.system.build.toplevel;
            malayan = config.flake.nixosConfigurations.malayan.config.system.build.toplevel;
            sumatran = config.flake.nixosConfigurations.sumatran.config.system.build.toplevel;
            docker = config.flake.homeConfigurations.root.activationPackage;
          };

          devShells.${system}.default = pkgs.mkShell {
            inherit (preCommitCheck) shellHook;

            packages = with pkgs; [
              git
              just
              nixfmt
              statix
              deadnix
            ];

            buildInputs = preCommitCheck.enabledPackages;
          };

        };
      }
    );
}
