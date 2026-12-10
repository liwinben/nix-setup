{ config, pkgs, ... }:
{
  services.netbird.enable = true;
  services.tailscale.enable = true;

  services.resolved.enable = true;
  networking.firewall.checkReversePath = "loose";
}
