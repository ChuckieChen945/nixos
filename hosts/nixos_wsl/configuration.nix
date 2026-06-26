########################################################################################
# wsl
########################################################################################
# nix-shell -p git --option substituters "https://mirrors.ustc.edu.cn/nix-channels/store https://cache.nixos.org"
# systemctl --user daemon-reload
# systemctl --user restart dbus.service
# sudo nixos-rebuild switch --flake path:/mnt/d/01_chezmoi/Windows/System32/drivers/etc/nixos --impure --option substituters "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"

# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../common.nix
    # include NixOS-WSL modules
    inputs.nixos-wsl.nixosModules.default
  ];
  home-manager.users.Chuckie = import ./home.nix;

  wsl = {
    enable = true;
    defaultUser = "Chuckie";

    wslConf = {
      boot = {
        systemd = true; # 启用 systemd
      };
      automount = {
        # 使用 1000 作为 uid，100 作为 gid
        options = "metadata,uid=1000,gid=100,umask=022,fmask=11";
      };
    };
  };

  networking.hostName = "nixos-wsl";

  nix.settings = {
    # 优先使用国内镜像源
    substituters = [
      #   "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" # 清华大学镜像源
      #   "https://mirror.sjtu.edu.cn/nix-channels/store" # 上海交通大学镜像源
      #   "https://mirrors.ustc.edu.cn/nix-channels/store" # 中国科学技术大学镜像源
      "https://cache.nixos.org" # 保留官方作为备份
    ];

    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];

    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # 设置 nix-daemon 使用代理
  #   systemd.services.nix-daemon.environment = {
  #     http_proxy = "http://127.0.0.1:10808";
  #     https_proxy = "http://127.0.0.1:10808";
  #   };

  boot.kernel.sysctl = {
    "vm.overcommit_memory" = "1"; # 解决 netbox 运行时的内存分配问题
  };

  # 软件包
  environment.systemPackages = with pkgs; [
    chezmoi
    nil # nix 语言相关
    nixfmt # Nix 社区推荐的格式化工具 (以前叫 nixfmt)
    git
    git-extras
    git-lfs
    wget # code server 需要 wget 来下载 vscode-server 的二进制文件
    net-tools
    traceroute
    neovim
    python3
    eza
    fastfetch
    zsh
    zsh-completions
    starship
    zoxide
    sing-box
    wl-clipboard # nvim剪切板
    aria2
    # python3 # 不全局安装python。全由uv管理
    uv
    yt-dlp
    deno # yt-dlp n challenge solving 的依赖
    ffmpeg # yt-dlp 的依赖。
    pandoc
    direnv
    sing-box
    sshpass
    powershell
    bat
    fd
    fzf
    ripgrep
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  ######################################################################################
  # VS Code Server 配置项
  ######################################################################################
  # 启用 nix-ld
  programs = {

    # 确保 zsh 被启用
    zsh = {
      enable = true;

      # 启用 Oh My Zsh（可选，如果不需要可以不开启）
      # ohMyZsh = {
      #   enable = true;
      # };

      # 启用插件：这会自动下载并处理好 source 的路径
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      # 对于 zsh-vi-mode，通常可以通过 zshrc 的 extraConfig 手动加载
      # 或者直接安装对应的包
      interactiveShellInit = ''
        # 启用 vi 模式
        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
      '';
    };
    starship.enable = true;
    zoxide.enable = true;
    nix-ld = {
      enable = true;
      # 为了让 VS Code Server 运行，需要添加一些基础库依赖
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
      ];
    };
  };

  ######################################################################################
  # Docker 配置项
  ######################################################################################
  virtualisation.docker = {
    enable = true;

    # 正确的配置路径是 daemon.settings
    daemon.settings = {

      registry-mirrors = [
        "https://docker.1panel.live"
        "https://docker.1ms.run"
        "https://docker.xuanyuan.me"
        "https://dytt.online"
        "https://lispy.org"
        "https://docker.xiaogenban1993.com"
        "https://docker-0.unsee.tech"
        "https://666860.xyz"
        "https://hub.rat.dev"
        "https://docker.m.daocloud.io"
        "https://dockerproxy.net"
        "https://demo.52013120.xyz"
        "https://proxy.vvvv.ee"
        "https://registry.cyou"
        "https://mirror.ccs.tencentyun.com"
      ];
      #   proxies = {
      #     http-proxy = "http://127.0.0.1:10808";
      #     https-proxy = "http://127.0.0.1:10808";
      #     no-proxy = "localhost,127.0.0.1,<local>,docker-registry.somecorporation.com,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16";
      #   };
      userland-proxy = false; # 关闭用户空间代理，改用系统级代理 解决 windows 访问容器时 127.0.0.1 映射问题
    };
  };
  users.users.Chuckie = {
    extraGroups = [
      "wheel"
      "docker"
    ];
    shell = pkgs.zsh;
  };
  networking = {
    nftables.enable = true;
    firewall.enable = false;
    getaddrinfo = {
      enable = true;
      precedence = {
        "::ffff:0:0/96" = 100;
      };
    };
  };
}
#  TODO: 处理： \\wsl.localhost\nixos\home\nixos\.vscode-server\extensions 相关
