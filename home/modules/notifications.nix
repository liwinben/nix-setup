{ config, pkgs, ... }:

{
  services.batsignal = {
    enable = true;

    extraArgs = [
      "-w" "30"
      "-c" "15"
      "-d" "0"
      "-f" "0"
      "-p"
      "-m" "3"
      "-e"

      # notification messages
      "-W" "Battery low. Connect your charger."
      "-C" "Critical battery. Connect your charger immediately."
      "-P" "Charger connected."
      "-U" "Charger disconnected."
    ];
  };
}
