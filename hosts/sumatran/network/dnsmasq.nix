_: {
  flake.modules.nixos.sumatran =
    _:
    let
      lanIf = "enp1s0";
      lanIp = "192.168.50.1";
    in
    {
      services.dnsmasq = {
        enable = true;

        settings = {
          interface = lanIf;
          bind-interfaces = true;

          dhcp-range = [
            "192.168.50.100,192.168.50.200,255.255.255.0,12h"
          ];

          # Keep amur's source address stable for its Mihomo UDP direct rule.
          dhcp-host = [
            "34:5a:60:1e:ea:bc,amur,192.168.50.134,infinite"
          ];

          dhcp-option = [
            "3,${lanIp}"
            "6,${lanIp}"
          ];

          domain-needed = true;
          bogus-priv = true;
          no-resolv = true;

          server = [
            "1.1.1.1"
            "8.8.8.8"
          ];
        };
      };
    };
}
