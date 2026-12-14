{ config, pkgs, ... }:

{
  programs.wlogout = {
    enable = true;
    style = ../../configs/wlogout/style.css;

    layout = [
      {
        label = "logout";
        action = "uwsm stop";
        text = "Logout";
        keybind = "e";
      }
      {
        label = "suspend";
        action = "systemctl suspend";
        text = "Suspend";
        keybind = "u";
      }
      {
        label = "reboot";
        action = "systemctl reboot";
        text = "Reboot";
        keybind = "r";
      }
      {
        label = "shutdown";
        action = "systemctl poweroff";
        text = "Shutdown";
        keybind = "s";
      }
    ];
  };

  xdg.configFile."wlogout/icons" = {
    source = "${config.programs.wlogout.package}/share/wlogout/icons";
    recursive = true;
  };
}
