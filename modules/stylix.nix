{ config, pkgs, ... }:

{
  stylix = {
    enable = true;
    enableReleaseChecks = false;
    polarity = "dark";
    image = ../wallpapers/Beach_desktop.png; 

    base16Scheme = {
      base00 = "0e1721";
      base01 = "182433";
      base02 = "253447";
      base03 = "5d6772";
      base04 = "8f9aa6";
      base05 = "c2c5c7";
      base06 = "d5d8da";
      base07 = "e8ebed";
      base08 = "D0B9B8";
      base09 = "73A5C6";
      base0A = "8DB0C7";
      base0B = "5F9CC4";
      base0C = "8DB0C7";
      base0D = "6E94B3";
      base0E = "9E9FAC";
      base0F = "D0B9B8";
    };

    targets.fontconfig.enable = false;
  };
}

