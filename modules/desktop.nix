{ config, pkgs, ... }:
{
# audio
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

# bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

# power and battery
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

# security
  security.polkit.enable = true;
  security.pam.services.hyprlock = {};

# GPU Drivers
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };
}
