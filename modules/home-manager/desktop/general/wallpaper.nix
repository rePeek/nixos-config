# Link the shared wallpaper collection into each desktop user's home.
_: {
  flake.modules.homeManager.desktop =
    { config, lib, ... }:
    let
      cfg = config.custom.desktop.defaults.wallpaper;
      wallpaperFiles = builtins.readDir cfg.directory;
      imageExtensions = [
        ".avif"
        ".bmp"
        ".exr"
        ".gif"
        ".heif"
        ".jpeg"
        ".jpg"
        ".jxl"
        ".png"
        ".webp"
      ];
      wallpaperNames = lib.filter (
        name:
        wallpaperFiles.${name} == "regular"
        && lib.any (extension: lib.hasSuffix extension (lib.toLower name)) imageExtensions
      ) (builtins.attrNames wallpaperFiles);
    in
    {
      options.custom.desktop.defaults.wallpaper = {
        directory = lib.mkOption {
          type = lib.types.path;
          default = ../../../../assets/wallpapers;
          description = "Directory containing wallpaper images for this user.";
        };

        collectionDirectory = lib.mkOption {
          type = lib.types.str;
          default = "Pictures/wallpapers/nixos";
          description = "Home-relative directory used for wallpaper collection links.";
        };
      };

      config = {
        assertions = [
          {
            assertion = wallpaperNames != [ ];
            message = "custom.desktop.defaults.wallpaper.directory does not contain any supported wallpaper image.";
          }
        ];

        home.file = lib.listToAttrs (
          map (name: {
            name = "${cfg.collectionDirectory}/${name}";
            value.source = cfg.directory + "/${name}";
          }) wallpaperNames
        );
      };
    };
}
