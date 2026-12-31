{ config, lib, pkgs, ... }:

{
  imports = [
      ./hardware-configuration.nix
      ../../modules/fonts.nix
      ../../modules/vpn.nix
      ../../modules/ssh.nix
      ../../modules/chomusuke/moonshine.nix
      ../../modules/steam.nix
      ../../modules/docker.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    git
    neovim
    tree
    lutris
  ];

  networking.hostName = "chomusuke";
  networking.networkmanager.enable = true;
  networking.networkmanager.ensureProfiles.profiles."Wired connection 1" = {
    connection.id = "Wired connection 1";
    connection.type = "ethernet";
    connection.interface-name = "enp13s0";
    ethernet.wake-on-lan = 64;
  };

  users.users.touka = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    shell = pkgs.zsh;
  };
# mount 
  fileSystems."/data" = {
    device = "/dev/disk/by-uuid/cdfab2aa-4e50-45ad-990f-42375f24a322";
    fsType = "ext4";
    options = [ "nofail" ];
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

