_: {
  flake.modules.nixos.desktop = _: {
    config = {
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
        wireplumber.extraConfig."10-bluetooth-profile-switching" = {
          "wireplumber.settings" = {
            # Keep manual A2DP/HFP selections stable when a capture stream ends.
            "bluetooth.autoswitch-to-headset-profile" = false;
          };
        };
      };

      security.rtkit.enable = true;
      services.pulseaudio.enable = false;

    };
  };
}
