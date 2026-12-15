{ config, pkgs, ... }:

{
  home.packages = [
    pkgs.satty

    (pkgs.writeShellApplication {
      name = "screenshot";
      text = builtins.readFile ../../scripts/screenshot.sh;
    })
  ];

  xdg.configFile."satty/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nix-setup/configs/satty/config.toml";

  xdg.configFile."satty/overrides.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nix-setup/configs/satty/overrides.css";
}
