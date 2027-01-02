_: {
  flake.modules.nixos.malayan = {
    services.my-derper = {
      enable = true;
      ip = "47.98.144.165";
      derpPort = 54443;
      stunPort = 53478;
      verifyClients = true;
    };
  };
}
