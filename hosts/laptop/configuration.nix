{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/fonts.nix
    ../../modules/vpn.nix
#    ../../modules/stylix.nix
    ../../modules/keyd.nix
    ../../modules/hyprland.nix
    ../../modules/umbriel.nix
    ../../modules/brightness.nix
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

# bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
  };

  services.upower.enable = true;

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




