# 项目入口与依赖管理
{
  description = "My NixOS Configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    # nixpkgs.url = "git+https://mirrors.nju.edu.cn/git/nixpkgs.git?ref=nixos-26.05&shallow=1";
    # nixpkgs.url = "git+https://mirrors.tuna.tsinghua.edu.cn/git/nixpkgs.git?ref=nixos-26.05&shallow=1";
    # nixpkgs.url = "https://mirrors.ustc.edu.cn/nix-channels/nixos-26.05/nixexprs.tar.xz";

    nixos-wsl.url = "github:nix-community/NixOS-WSL";
    # nixos-wsl.url = "git+https://gitclone.com/github.com/nix-community/NixOS-WSL.git?ref=master&shallow=1";
    # home-manager.url = "github:nix-community/home-manager";
    home-manager.url = "git+https://gitee.com/mirrors/home-manager-nix.git?ref=master&shallow=1";

    # sops-nix.url = "github:Mic92/sops-nix";
    # colmena.url = "github:zhaofengli/colmena";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-wsl,
      home-manager,
      # sops-nix,
      # colmena,
      ...
    }@inputs:
    let
      mkHost =
        {
          configurationPath,
          userName,
        }:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            configurationPath
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.${userName} = import ./home.nix;
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos-wsl = mkHost {
          configurationPath = ./hosts/nixos_wsl/configuration.nix;
          userName = "Chuckie";
        };

        racknerd-cloud = mkHost {
          configurationPath = ./hosts/racknerd_cloud/configuration.nix;
          userName = "Chuckie";
        };

        nuc-box = mkHost {
          configurationPath = ./hosts/nuc_box/configuration.nix;
          userName = "Chuckie";
        };
      };
    };
}
