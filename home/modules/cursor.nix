{ config, pkgs, ... }:
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.phinger-cursors;
    name = "phinger-cursor-light";
    size = 24;

    gtk.enable = true;
    x11.enable = true;
  };
}
