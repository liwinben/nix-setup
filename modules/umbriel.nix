{ config, pkgs, ... }:
{
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "liwin" ];
    settings = {
      session.default = "umbriel";
      user.default = "liwin";
    };
  };

  programs.umbriel.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
