# 核心复用模块

{
  config,
  sops-nix,
  ...
}:
{
  imports = [ sops-nix.nixosModules.sops ];

  services.tailscale.enable = true;

  # sops-nix 定义密钥路径
  sops.defaultSopsFile = ../secrets/secrets.yaml;
  sops.secrets.tailscale_auth_key = { };

  # 将密钥自动注入 Tailscale 服务
  services.tailscale.authKeyFile = config.sops.secrets.tailscale_auth_key.path;
}
