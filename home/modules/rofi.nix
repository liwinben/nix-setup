{ config, pkgs, ... }:

{
  programs.rofi.enable = true;

  xdg.configFile."rofi" = {
    source = ../../configs/rofi;
    recursive = true;
  };
}
