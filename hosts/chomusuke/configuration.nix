{ config, lib, pkgs, ... }:

{
  imports = [
      ./hardware-configuration.nix
      ../../modules/fonts.nix
      ../../modules/vpn.nix
      ../../modules/ssh.nix
      ../../modules/moonshine.nix
      ../../modules/steam.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    git
    neovim
  ];

  networking.hostName = "chomusuke";
  networking.networkmanager.enable = true;

  users.users.touka = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  time.timeZone = "Asia/Kolkata";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11"; # Did you read the comment?

}

