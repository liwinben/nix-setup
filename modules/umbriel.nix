{ config, pkgs, ... }:
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  programs.umbriel.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
