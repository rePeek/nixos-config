# Enable the generic graphics stack for desktop, gaming, and media workloads.
_: {
  flake.modules.nixos.desktop = _: {
    config = {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
    };
  };
}
