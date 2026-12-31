{ config, pkgs, ... }:
{
  services.moonshine = {
    enable = true;
    user = "touka";

    settings.application = [
      {
        title = "Steam";
	command = [ "/run/current-system/sw/bin/steam" "-steamos3" "steam://open/bigpicture" ];
	steam_integration = true;
      }
      {
        title = "Lutris";
	command = [ "/run/current-system/sw/bin/lutris" ];
      }
    ];

    settings.application_scanner = [
      {
        type = "steam";
	library = "$HOME/.local/share/Steam";
	command = [ "/run/current-system/sw/bin/steam" "-steamos3" "steam://rungameid/{game_id}" ];
      }
      {
        type = "lutris";
	command = [ "/run/current-system/sw/bin/lutris" "lutris:rungame/{slug}" ];
      }
    ];

    settings.ui.allowed_networks = [
      "127.0.0.1/32"
      "::1/128"
      "192.168.1.0/24"
    ];

  };

  networking.firewall = {
      allowedTCPPorts = [ 47984 47989 48010 47990 ];
      allowedUDPPorts = [ 47998 47999 48000 48001 5353 47990];
  };
}
