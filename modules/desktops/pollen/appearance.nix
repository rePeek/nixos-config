# Shared Pollen and Umbriel appearance geometry.
_: {
  flake.modules.homeManager.pollen-appearance =
    { lib, ... }:
    {
      options.custom.desktop.appearance = {
        radius = lib.mkOption {
          type = lib.types.ints.unsigned;
          default = 12;
          description = "Corner radius for application windows.";
        };

        gap = lib.mkOption {
          type = lib.types.ints.unsigned;
          default = 4;
          description = "Gap between tiled windows and shell elements.";
        };
      };
    };
}
