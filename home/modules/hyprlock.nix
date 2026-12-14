{ config, pkgs, ... }:

{
  programs.hyprlock = {
    enable = true;

    extraConfig = builtins.readFile ../../configs/hyprlock/hyprlock.conf;
  };

  xdg.configFile."hyprlock/wallpaper.png".source =
    ../../wallpapers/Beach_desktop.png;
}
