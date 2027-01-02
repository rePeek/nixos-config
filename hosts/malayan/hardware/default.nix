# Hardware facts are generated on the target cloud instance.
_: {
  flake.modules.nixos.malayan = {

    # Keep the cloud serial console available for boot diagnostics and recovery.
    boot.kernelParams = [
      "console=tty0"
      "console=ttyS0,115200n8"
    ];
  };
}
