{ config, pkgs, ... }:
{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    git
    neovim
    tree
    jellyfin-desktop
    haruna
    vesktop
    qbittorrent
    kitty
    brave
  ];


}
