{ config, pkgs, ... }:
{
  services.netbird.enable = true;
  services.tailscale.enable = true;
}
