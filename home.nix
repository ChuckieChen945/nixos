{
  config,
  pkgs,
  ...
}:

{
  # home-manager 必须配置 home.stateVersion
  home.stateVersion = "26.05"; # 请根据你的实际版本填写
  # FIXME: fzf不生效
  # programs.fzf = {
  #   enable = true;
  #   enableZshIntegration = true;
  # };
}
