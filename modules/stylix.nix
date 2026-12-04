{ config, pkgs, ... }:

{
  stylix = {
    enable = true;
    enableReleaseChecks = false;
    polarity = "dark";
    image = ../wallpapers/Beach_desktop.png; 

    base16Scheme = {
      base00 = "090b0f";
      base01 = "14171f";
      base02 = "212530";
      base03 = "757781";
      base04 = "8f9aa8";
      base05 = "b0b2be";
      base06 = "d5d0df";
      base07 = "f9daf4";
      base08 = "cab8bd";
      base09 = "f7d7c8";
      base0A = "f0d7d5";
      base0B = "aacbed";
      base0C = "9dc3e9";
      base0D = "a6b2c1";
      base0E = "cfcada";
      base0F = "f8d5f2";
    };

    targets.fontconfig.enable = false;
  };
}

