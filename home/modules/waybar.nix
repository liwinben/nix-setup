{ config, pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    systemd.targets = [ "graphical-session.target" ];
  };

  xdg.configFile."waybar" = {
    source = ../../configs/waybar;
    recursive = true;
  };
}
