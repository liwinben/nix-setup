{ config, pkgs, ...}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    systemd.enable = false;
    configType = "lua";
  };

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  xdg.configFile."hypr" = {
    source = ../../configs/hypr;
    recursive = true;
    force = true;
  };
}
