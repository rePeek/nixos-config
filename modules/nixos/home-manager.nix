{ usernames }:
{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  desktopUsers = lib.attrByPath [ "custom" "desktop" "users" ] [ ] config;

  userType = lib.types.submodule {
    options = {
      extraPackages = lib.mkOption {
        type = lib.types.listOf lib.types.package;
        default = [ ];
        description = "Extra Home Manager packages for this user on this host.";
      };

      desktop.umbriel.outputs = lib.mkOption {
        type = lib.types.attrsOf (pkgs.formats.toml { }).type;
        default = { };
        description = "Host-specific Umbriel output settings keyed by display connector or identity.";
      };

      desktop.extra.enable = lib.mkEnableOption "extra desktop applications for this user";
    };
  };

  userHomeModule =
    username:
    let
      userCfg = config.custom.home.users.${username};
      userDesktopEnabled = lib.elem username desktopUsers;
      homeRole = if userDesktopEnabled then "desktop" else "server";
      userDesktopRole = homeRole == "desktop";
    in
    {
      imports = [
        ../home-manager/${homeRole}
        ../user/${username}/home.nix
      ];

      home.packages = userCfg.extraPackages;
    }
    // lib.optionalAttrs userDesktopRole {
      custom.desktop.umbriel.outputs = userCfg.desktop.umbriel.outputs;
      custom.desktop.extra.enable = userCfg.desktop.extra.enable;
    };
in
{
  options.custom.home.users = lib.mkOption {
    type = lib.types.attrsOf userType;
    default = { };
    description = "Host-specific Home Manager defaults keyed by username.";
  };

  config = {
    custom.home.users = lib.genAttrs usernames (_username: { });

    home-manager = {
      # Use system pkgs so overlays stay consistent.
      useGlobalPkgs = true;
      # Install packages into the user environment.
      useUserPackages = true;
      backupFileExtension = "bkp";
      sharedModules = [
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
      ];
      extraSpecialArgs = {
        inherit inputs;
        nvimPkg = inputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default;
      };
      users = builtins.listToAttrs (
        map (username: {
          name = username;
          value = userHomeModule username;
        }) usernames
      );
    };
  };
}
