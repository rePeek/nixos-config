_: {
  flake.modules.nixos.desktop-users = { config, lib, ... }: {
    options.custom.desktop = {
      users = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = config.custom.users.enabled;
        defaultText = lib.literalExpression "config.custom.users.enabled";
        description = "Users that receive the system desktop defaults through Home Manager.";
      };
    };
  };
}
