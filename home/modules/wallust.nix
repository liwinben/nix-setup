{ config, pkgs, ... }:
{
  home.packages = [ pkgs.wallust ];
  
  xdg.configFile."wallust" = {
    source = ../../configs/wallust;
    recursive = true;
  };
}
