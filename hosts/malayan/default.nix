{ config, inputs, ... }:
let
  nixosModules = config.flake.modules.nixos;
in
{
  flake.nixosConfigurations.malayan = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [
      inputs.disko.nixosModules.disko
      nixosModules.core
      nixosModules.malayan
    ];
  };

  flake.modules.nixos.malayan =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      networking.hostName = "malayan";

      custom = {
        boot.mode = "uefi";
      };

      services.openssh.settings.PermitRootLogin = lib.mkForce "prohibit-password";

      users.users.root.openssh.authorizedKeys.keys = lib.unique (
        [
          # Keep the installing host explicitly authorized after reinstalling.
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ43pkqashtye7OIr1TPJ2lJTwy2NCKotVspszQRY6tS asen@amur"
        ]
        ++ config.custom.ssh.sharedAuthorizedKeys
      );

      environment.systemPackages = [ pkgs.openssl ];
    };
}
