{ config, pkgs, ... }:

{
  services.swaync = {
    enable = true;

    settings = {
      positionX = "right";
      positionY = "top";

      layer = "overlay";
      control-center-layer = "overlay";

      control-center-width = 380;
      control-center-margin-top = 52;
      control-center-margin-right = 10;
      control-center-margin-bottom = 10;

      notification-window-width = 350;

      timeout = 5;
      timeout-low = 3;
      timeout-critical = 0;

      widgets = [
        "title"
        "dnd"
        "notifications"
      ];
    };
  };

  home.packages = [
    pkgs.libnotify
  ];
}
