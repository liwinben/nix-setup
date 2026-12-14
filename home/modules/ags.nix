{ config, pkgs, ... }:

{
  programs.ags = {
    enable = true;
    configDir = ../../configs/ags;
  };
}
