# System user profiles enabled by each host.
_: {
  flake.modules.nixos.server = { lib, ... }: {
    options.custom.users.enabled = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "System user profiles enabled on this host.";
    };
  };
}
