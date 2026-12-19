{ config, pkgs, ... }:
{
  services.swayosd = {
    enable = true;
    topMargin= 0.85;
  };
  xdg.configFile."swayosd" = {
    source = ../../configs/swayosd;
    recursive = true;
  };
}
