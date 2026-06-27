{
  config,
  lib,
  pkgs,
  ...
}:

{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    substituters = [
      #   "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" # 清华大学镜像源
      #   "https://mirror.sjtu.edu.cn/nix-channels/store" # 上海交通大学镜像源
      #   "https://mirrors.ustc.edu.cn/nix-channels/store" # 中国科学技术大学镜像源
      "https://cache.nixos.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  time.timeZone = "Asia/Shanghai";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "zh_CN.UTF-8";
    LC_IDENTIFICATION = "zh_CN.UTF-8";
    LC_MEASUREMENT = "zh_CN.UTF-8";
    LC_MONETARY = "zh_CN.UTF-8";
    LC_NAME = "zh_CN.UTF-8";
    LC_NUMERIC = "zh_CN.UTF-8";
    LC_PAPER = "zh_CN.UTF-8";
    LC_TELEPHONE = "zh_CN.UTF-8";
    LC_TIME = "zh_CN.UTF-8";
  };

  networking = {
    networkmanager.enable = true;
    nftables.enable = true;
    firewall.enable = false;
    getaddrinfo = {
      enable = true;
      precedence = {
        "::ffff:0:0/96" = 100;
      };
    };
  };
  services.openssh.enable = true;

  programs = {

    zsh.enable = true;
    starship.enable = true;
    zoxide.enable = true;

    # 启用 nix-ld
    nix-ld = {
      enable = true;
      # 为了让 VS Code Server 运行，需要添加一些基础库依赖
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    git
    neovim
    curl
    wget
    zsh
  ];
}
