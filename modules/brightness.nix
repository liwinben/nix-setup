{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    brightnessctl
  ];

  services.udev.packages = [ pkgs.brightnessctl ];
}
