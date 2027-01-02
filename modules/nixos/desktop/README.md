# 桌面 profile

`modules/nixos/desktop/` 只放图形会话相关配置；导入该目录即启用桌面基础能力。

`modules/nixos/desktop/default.nix` 负责桌面主机的默认能力选择。桌面基础能力放在 `core/` 中固定启用；没有对应硬件或不想启用时，主机使用 NixOS 原生选项配合 `lib.mkForce false` 覆盖，例如关闭蓝牙可设置 `hardware.bluetooth.enable = lib.mkForce false`。

目录职责：

- `core/`：图形、音频、蓝牙、输入法、字体、基础桌面工具和 Wayland portal。
- `shell/`：Pollen 桌面会话（含 Umbriel）和 greetd/tuigreet 登录界面。
- `avatar.nix`、`gaming.nix`、`nvidia.nix` 和 `theme.nix`：需要系统或硬件集成的桌面能力。

默认应用、用户应用配置、Firefox 代理、壁纸和 XDG MIME 关联在 `modules/home-manager/desktop/general/` 中应用；额外 GUI 软件由 `modules/home-manager/desktop/extra/` 提供；CS2 launcher 和 autoexec 由 `modules/home-manager/desktop/cs-config/` 提供。系统侧桌面模块只保留确实需要 NixOS 集成的部分，例如 AccountsService 头像、fcitx5 系统输入法和 Steam/GameMode。主机级用户差异通过 `custom.home.users.<username>` 传给 Home Manager。

底层硬件或系统能力按适用范围放置：

- 音频栈在 `modules/nixos/desktop/core/audio.nix`，蓝牙硬件支持在 `modules/nixos/desktop/core/bluetooth.nix`；网络服务仍由主机网络配置负责。
- 图形基础栈在 `modules/nixos/desktop/core/graphics.nix`，NVIDIA 策略仍在 `modules/nixos/desktop/nvidia.nix`。

首次部署 Pollen 后建议重启，让 greetd 加载新的登录界面。登录后先检查锁屏解锁、Fcitx5 和屏幕共享；若新会话无法启动，可从启动菜单选择上一个 NixOS generation。
