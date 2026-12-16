
{ config, pkgs, ... }:

{
  services.swaync = {
    enable = true;

    style = ../../configs/swaync/style.css;

    settings = {
      positionX = "right";
      positionY = "top";

      cssPriority = "user";
      layer = "overlay";
      control-center-layer = "overlay";

      fit-to-screen = false;

      control-center-width = 380;
      control-center-height = 550;

      control-center-margin-top = 8;
      control-center-margin-right = 10;
      control-center-margin-bottom = 10;

      notification-window-width = 350;

      timeout = 5;
      timeout-low = 3;
      timeout-critical = 0;

      relative-timestamps = true;
      notification-grouping = false;
      transition-time = 200;

      notification-visibility = {
        battery = {
          state = "transient";
	  app-name = "^batsignal$";
	};
      };

      widgets = [
        "mpris"
        "title"
        "dnd"
        "notifications"
      ];

      widget-config = {
        mpris = {
          autohide = true;
          show-album-art = "always";
        };

        title = {
          text = "NOTIFICATIONS";
          clear-all-button = true;
          button-text = "󰩺  CLEAR";
        };

        dnd = {
          text = "DO NOT DISTURB";
        };

        notifications = {
          vexpand = true;
        };
      };
    };
  };

  home.packages = [
    pkgs.libnotify
  ];
}

