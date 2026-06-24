# 项目入口与依赖管理
{
  description = "我的 GitOps 网络配置";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    sops-nix.url = "github:Mic92/sops-nix";
    colmena.url = "github:zhaofengli/colmena";
  };

  outputs = { self, nixpkgs, sops-nix, colmena, ... }: {
    # Colmena 的配置入口
    colmena = {
      meta = {
        nixpkgs = import nixpkgs { system = "x86_64-linux"; };
        nodeSpecialArgs = { inherit sops-nix; };
      };

      # 定义你的节点
      server-a = {
        deployment.targetHost = "192.168.1.10";
        imports = [ ./hosts/server-a/configuration.nix ./modules/tailscale.nix ];
      };
    };
  };
}