{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/fonts.nix
    ../../modules/netbird.nix
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "laptop";
  networking.networkmanager.enable = true;

  users.users.liwin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

# desktop environment

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;
  programs.kde-pim.enable = false;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
    okular
    discover
    konsole
  ];

# bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

# stylix
#  stylix = {
#    enable = true;
#    enableReleaseChecks = false;
#    image = ../../wallpapers/Beach_desktop.png;
#  };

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




