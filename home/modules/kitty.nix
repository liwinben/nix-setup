{ config, pkgs, ... }:
{
  programs.kitty = {
    enable = true;
    extraConfig = builtins.readFile ../../configs/kitty/kitty.conf;
  };
}
