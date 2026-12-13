{ config, pkgs, ... }:
{
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    git
    neovim
    tree
    jellyfin-desktop
    haruna
    vesktop
    qbittorrent
    brave
    yazi
    wallust
    playerctl
#    matugen
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    initContent = builtins.readFile ../configs/zsh/zshrc;
  };

  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../configs/zsh/starship.toml);
  };

  programs.umbriel = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../configs/umbriel/config.toml);
  };

  programs.noctalia = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../configs/noctalia/config.toml);
  };

  programs.kitty = {
    enable = true;
    extraConfig = builtins.readFile ../configs/kitty/kitty.conf;
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    font = {
      name= "JetBrainsMono Nerd Font";
      size = 10;
    };
  };

#  stylix.targets = {
#    kitty.enable = true;
#    kde.enable = false;
#    gtk.fonts.enable = false;
#    qt.fonts.enable = false;
#  };

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    systemd.enable = false;
    configType = "lua";
  };

  xdg.configFile."hypr" = {
    source = ../configs/hypr;
    recursive = true;
    force = true;
  };

  xdg.configFile."theme" = {
    source = ../themes;
    recursive = true;
    force = true;
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      wallpaper = [
        {
          monitor = "";
	  path = "${../wallpapers/Beach_desktop.png}";
	}
      ];
    };
  };
  # xdg.configFile."matugen" = {
  #   source = ../configs/matugen;
  # };
  #
  xdg.configFile."umbriel" = {
    source = ../configs/umbriel;
    recursive = true;
    force = true;
  };
}
