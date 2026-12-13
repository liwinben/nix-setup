{ config, pkgs, ... }:
{
  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../../configs/zsh/starship.toml);
  };
}
