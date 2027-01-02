# Enable the generic graphics stack for desktop, gaming, and media workloads.
_: {
  flake.modules.nixos.graphics = _: {
    config = {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
    };
  };
}
