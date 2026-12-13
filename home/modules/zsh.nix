{ config, pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    initContent = builtins.readFile ../../configs/zsh/zshrc;
  };
}
