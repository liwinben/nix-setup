{ config, pkgs, ... }:
{
  home.stateVersion = "26.05";

  imports = [
    ../modules/cursor.nix
    ../modules/zsh.nix
    ../modules/starship.nix
    ../modules/kitty.nix
    ../modules/hyprland.nix
    ../modules/hypridle.nix
    ../modules/hyprlock.nix
    ../modules/waybar.nix
    ../modules/wlogout.nix
    ../modules/swaync.nix
    ../modules/swayosd.nix
    ../modules/awww.nix
    ../modules/wallust.nix
    ../modules/matugen.nix
    ../modules/rofi.nix
    ../modules/notifications.nix
    ../modules/neovim.nix
    ../modules/screenshot.nix
    ../modules/yazi.nix
  ];

  home.packages = with pkgs; [
    git
    tree
    jellyfin-desktop
    vesktop
    mpv
    qbittorrent
    brave
    pavucontrol
    pamixer
    playerctl
    brightnessctl
    wl-clipboard
    grim
    slurp
    libnotify
    networkmanagerapplet
    moonlight-qt
    bluetui
    lutris
    unar
  ];

  home.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  services.hyprpolkitagent.enable = true;

  services.cliphist = {
    enable = true;
    allowImages = false;
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };

    font = {
      name= "JetBrainsMono Nerd Font";
      size = 10;
    };
  };
}
