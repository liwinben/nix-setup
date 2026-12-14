{ config, pkgs, ... }:
{
  home.stateVersion = "26.05";

  imports = [
    ../modules/zsh.nix
    ../modules/starship.nix
    ../modules/kitty.nix
    ../modules/hyprland.nix
  ];

  home.packages = with pkgs; [
    git
    neovim
    tree
    jellyfin-desktop
    haruna
    vesktop
    qbittorrent
    brave
    yazi
    pavucontrol
    pamixer
    playerctl
    brightnessctl
    wl-clipboard
    cliphist
    grim
    slurp
    libnotify
    hyprpolkitagent
    networkmanagerapplet
  ];

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    font = {
      name= "JetBrainsMono Nerd Font";
      size = 10;
    };
  };
}
