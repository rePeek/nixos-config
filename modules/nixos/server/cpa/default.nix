# CLIProxyAPI — NixOS module entry.
_: {
  flake.modules.nixos.server =
    { lib, ... }:
    let
      cfg = lib.mkEnableOption "CLIProxyAPI service";
    in
    {

      options.custom.server.cpa.enable = cfg;
    };
}
