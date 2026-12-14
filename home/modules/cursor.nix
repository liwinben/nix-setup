{ config, pkgs, ... }:
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.phinger-cursors;
    name = "phinger-cursors-light";
    size = 24;

    gtk.enable = true;
    x11.enable = true;
  };
}
