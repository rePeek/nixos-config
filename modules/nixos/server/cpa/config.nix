# CLIProxyAPI 二进制包与配置文件。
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

      yaml = pkgs.formats.yaml { };

      cpaConfig = yaml.generate "cli-proxy-api.yaml" {
        # 监听所有 IPv4 地址，访问范围由主机防火墙控制。
        host = "0.0.0.0";
        port = 8317;

        # OAuth 登录文件必须存放在可写目录。
        auth-dir = cfg.dataDir + "/auth";

        # 注意：真实密钥放这里会进入 Nix store。
        # 初期测试可以这样用，后面建议改成 sops-nix。
        api-keys = [
          "sk-1234"
        ];

        debug = false;

        # 建议由 journald 保存日志。
        logging-to-file = false;
        usage-statistics-enabled = false;

        # 管理 API 已关闭：不配置 secret-key 时 CPA 不注册 /v0/management 路由。
        # 所有改动直接落到本文件，避免运行时状态与声明式配置分叉。
        remote-management = {
          allow-remote = false;
          disable-control-panel = true;

          # 面板已禁用，同时禁止运行时自动下载更新。
          disable-auto-update-panel = true;
        };

        routing = {
          strategy = "round-robin";

          # 同一会话尽量固定使用同一个账号，
          # 对多轮对话和 prompt cache 更友好。
          session-affinity = true;
          session-affinity-ttl = "1h";
        };

        request-retry = 3;
        max-retry-credentials = 0;
        max-retry-interval = 30;

        ws-auth = true;

        quota-exceeded = {
          switch-project = true;
          switch-preview-model = true;
          antigravity-credits = true;
        };

        codex = {
          identity-confuse = false;
          optimize-multi-agent-v2 = false;
        };

        plugins = {
          enabled = false;
          dir = cfg.dataDir + "/plugins";
          configs = { };
        };
      };
    in
    {
      options.custom.server.cpa = {
        dataDir = lib.mkOption {
          type = lib.types.str;
          default = "/var/lib/cli-proxy-api";
          description = "CPA runtime data directory (config, auth, plugins).";
        };

        configPath = lib.mkOption {
          type = lib.types.str;
          default = "${cfg.dataDir}/config.yaml";
          readOnly = true;
          description = "Resolved config file path, used by both config and service modules.";
        };

        configFile = lib.mkOption {
          type = lib.types.path;
          default = cpaConfig;
          readOnly = true;
          internal = true;
          description = "Nix store path of the generated config file.";
        };
      };

      config = lib.mkIf cfg.enable {
        # 让你可以直接在终端运行 cli-proxy-api。
        environment.systemPackages = [
          cpa
        ];
      };
    };
}
