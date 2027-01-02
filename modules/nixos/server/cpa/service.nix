# CLIProxyAPI 系统用户、数据目录和 systemd 服务。
{ inputs, ... }: {
  flake.modules.nixos.server =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.custom.server.cpa;

      system = pkgs.stdenv.hostPlatform.system;

      cpa = inputs.llm-agents.packages.${system}.cli-proxy-api;

    in
    {
      config = lib.mkIf cfg.enable {
        users.groups.cli-proxy-api = { };

        users.users.cli-proxy-api = {
          isSystemUser = true;
          group = "cli-proxy-api";

          home = cfg.dataDir;
          createHome = true;
        };

        systemd.tmpfiles.rules = [
          "d ${cfg.dataDir}         0700 cli-proxy-api cli-proxy-api -"
          "d ${cfg.dataDir}/auth    0700 cli-proxy-api cli-proxy-api -"
          "d ${cfg.dataDir}/plugins 0700 cli-proxy-api cli-proxy-api -"
        ];

        systemd.services.cli-proxy-api = {
          description = "CLIProxyAPI";
          documentation = [ "https://github.com/router-for-me/CLIProxyAPI" ];

          wantedBy = [ "multi-user.target" ];
          after = [ "network-online.target" ];
          wants = [ "network-online.target" ];

          serviceConfig = {
            Type = "simple";

            User = "cli-proxy-api";
            Group = "cli-proxy-api";

            WorkingDirectory = cfg.dataDir;

            # 每次启动前从 Nix store 复制最新配置到可写目录。
            ExecStartPre = "+${pkgs.coreutils}/bin/install -o cli-proxy-api -g cli-proxy-api -m 0600 ${cfg.configFile} ${cfg.configPath}";

            ExecStart = ''
              ${lib.getExe cpa} \
                -config ${cfg.configPath}
            '';

            Restart = "on-failure";
            RestartSec = "5s";

            # systemd 安全加固。
            NoNewPrivileges = true;
            PrivateTmp = true;
            ProtectHome = true;
            ProtectSystem = "strict";

            ReadWritePaths = [
              cfg.dataDir
            ];

            UMask = "0077";
          };
        };
      };
    };
}
