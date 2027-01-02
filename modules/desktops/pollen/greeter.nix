# greetd entry point for the Pollen session.
{ inputs, ... }:
{
  flake.modules.nixos.pollen-greeter =
    { lib, pkgs, ... }:
    let
      packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd ${lib.getExe packages.pollen-session}";
      };
    };
}
