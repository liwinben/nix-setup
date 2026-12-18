{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/fonts.nix
    ../../modules/vpn.nix
    ../../modules/keyd.nix
    ../../modules/hyprland.nix
    ../../modules/desktop.nix
    ../../modules/steam.nix
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "laptop";
  networking.networkmanager.enable = true;

  users.users.liwin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };

# bootloader
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    maxGenerations = 5;
    extraEntries = ''
      /Windows
        protocol: efi
        path: guid(4b3dbc94-b240-4165-869d-538c522a113d):/EFI/Microsoft/Boot/bootmgfw.efi
    '';
  };
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.05";
}




