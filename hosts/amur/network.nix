# Network configuration for amur.
_: {
  flake.modules.nixos.amur = _: {
    networking = {
      networkmanager.enable = true;
      nameservers = [
        "8.8.8.8"
        "8.8.4.4"
        "1.1.1.1"
        "114.114.114.114"
      ];
      firewall = {
        allowedTCPPorts = [
          22
          # iw3-player
          1304
        ];
        allowedUDPPorts = [ ];
      };
    };
  };
}
