
```
├── flake.nix              # 项目入口：定义系统、锁文件和依赖管理
├── flake.lock             # 锁定所有组件的版本，确保可重现性
├── secrets/               # 存放 sops-nix 加密的密钥（不要上传明文）
│   ├── secrets.yaml       # 加密后的密钥集合
│   └── .sops.yaml         # sops 的规则定义
├── modules/               # 公共配置模块（跨主机复用）
│   ├── tailscale.nix      # Tailscale 的标准化配置
│   └── users.nix          # 通用用户配置
├── hosts/                 # 各个主机的特定配置
│   ├── server-a/
│   │   └── configuration.nix
│   └── laptop-b/
│       └── configuration.nix
└── pkgs/                  # 自定义的 Nix 包或脚本（可选）
```
