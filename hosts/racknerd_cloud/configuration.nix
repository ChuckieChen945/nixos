########################################################################################
# RackNerd
########################################################################################
# curl -O https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh && bash reinstall.sh nixos --username 'Chuckie' --ssh-key "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKjhVxNkriCQ00cKfmOcsIfjGCpnAX2ebklhBD7uGsjN chuckie_chen@outlook.com" --ssh-port '3456'
# reboot
# ssh -v -p 3456 Chuckie@173.254.237.182
# nixos-rebuild switch --flake 'path:./nixos#racknerd-cloud' --impure

# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ../common.nix
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;

  ############### Add by reinstall.sh ###############
  boot.loader.grub.device = "/dev/vda";
  swapDevices = [
    {
      device = "/swapfile";
      size = 1076;
    }
  ];
  boot.kernelParams = [ "console=tty0" ];
  users.users.Chuckie = {
    isNormalUser = true;
    home = "/home/Chuckie";
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKjhVxNkriCQ00cKfmOcsIfjGCpnAX2ebklhBD7uGsjN chuckie_chen@outlook.com"
    ];
  };
  security.sudo.extraRules = [
    {
      users = [ "Chuckie" ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
  services.openssh = {
    enable = true;
    ports = [ 3456 ];
    settings.PasswordAuthentication = false;
  };
  networking = {
    usePredictableInterfaceNames = false;
    interfaces.eth0.useDHCP = true;
  };
  ###################################################

  networking.hostName = "racknerd-cloud"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
