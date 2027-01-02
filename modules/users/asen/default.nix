# Shared system and Home Manager definitions for the asen user.
{ config, ... }:
let
  m = config.flake.modules;
in
{
  flake.modules.nixos.user-asen =
    {
      config,
      lib,
      options,
      pkgs,
      ...
    }:
    let
      cfg = config.custom.users.asen;
      gpgFingerprint = "F8D6A23D561E28EC2EB23E8FB8CF115BCA7F8C1A";
      hasDesktopAvatar = lib.hasAttrByPath [
        "custom"
        "desktop"
        "avatar"
        "users"
      ] options;
    in
    {
      options.custom.users.asen = {
        extraGroups = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Additional groups for the asen system account on this host.";
        };
      };

      config = lib.mkMerge [
        {
          custom.users.enabled = [ "asen" ];

          home-manager.users.asen.imports = [ m.homeManager.asen ];
        }
        (lib.mkIf (lib.elem "asen" config.custom.users.enabled) (
          {
            users.users.asen = {
              isNormalUser = true;
              description = "asen";
              home = "/home/asen";
              inherit (cfg) extraGroups;
              shell = pkgs.fish;
              openssh.authorizedKeys.keys = config.custom.ssh.sharedAuthorizedKeys;
            };

            programs.fish.enable = true;

            age.secrets.gpg-signing-key = {
              file = ../../../secrets/gpg-signing-key.age;
              owner = "asen";
              mode = "0400";
            };

            programs.gnupg.agent = {
              enable = true;
              enableSSHSupport = true;
              settings = {
                default-cache-ttl = 43200;
                max-cache-ttl = 43200;
              };
            };

            systemd.services.gpg-import-signing-key = {
              description = "Import GPG signing key for asen";

              wantedBy = [ "multi-user.target" ];

              serviceConfig = {
                Type = "oneshot";
                User = "asen";

                Environment = [
                  "HOME=/home/asen"
                  "GNUPGHOME=/home/asen/.gnupg"
                ];
              };

              script = ''
                mkdir -p "$GNUPGHOME"
                chmod 700 "$GNUPGHOME"

                if ! ${pkgs.gnupg}/bin/gpg \
                  --list-secret-keys "${gpgFingerprint}" >/dev/null 2>&1
                then
                  ${pkgs.gnupg}/bin/gpg \
                    --batch \
                    --import ${config.age.secrets.gpg-signing-key.path}
                fi
              '';
            };

            # Allow the user's flakes and command-line invocations to opt into extra substituters.
            nix.settings = {
              trusted-users = [ "asen" ];
              allowed-users = [ "asen" ];
            };
          }
          // lib.optionalAttrs hasDesktopAvatar {
            custom.desktop.avatar.users.asen = lib.mkDefault ../../../assets/avatars/asen.jpg;
          }
        ))
      ];
    };

  flake.modules.homeManager.asen = { pkgs, ... }: {
    home.file = {
      ".face".source = ../../../assets/avatars/asen.jpg;
      ".face.icon".source = ../../../assets/avatars/asen.jpg;
    };

    services.gpg-agent = {
      enable = true;
      defaultCacheTtl = 604800;
      maxCacheTtl = 604800;
      defaultCacheTtlSsh = 604800;
      maxCacheTtlSsh = 604800;
      pinentry.package = pkgs.pinentry-curses;
    };

    programs.git.settings = {
      user = {
        name = "rePeek";
        email = "senxlin@gmail.com";
        signingKey = "F8D6A23D561E28EC2EB23E8FB8CF115BCA7F8C1A";
      };

      commit.gpgSign = false;
      gpg.format = "openpgp";

      merge.tool = "codediff";
      mergetool.codediff.cmd = "nvim \"$MERGED\" -c \"CodeDiff --exit-on-close merge $MERGED\"";

      diff.tool = "codediff";
      difftool.codediff.cmd = "nvim \"$LOCAL\" \"$REMOTE\" +\"CodeDiff --exit-on-close file $LOCAL $REMOTE\"";
    };
  };
}
