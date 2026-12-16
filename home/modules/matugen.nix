{ config, pkgs, ... }:
{
  home.packages = [ pkgs.matugen ];

  xdg.configFile."matugen" = {
    source = ../../configs/matugen;
    recursive = true;
  };
}
