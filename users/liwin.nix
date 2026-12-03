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

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    initContent = builtins.readFile ../configs/zsh/zshrc;
  };

  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../configs/zsh/starship.toml);
  };
}
