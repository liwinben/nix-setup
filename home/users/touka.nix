{ configs, pkgs, ... }:
{
  home.stateVersion = "26.11";

  imports = [
    ../modules/zsh.nix
    ../modules/starship.nix
    ../modules/neovim.nix
  ];

  home.packages = with pkgs; [
    lutris    
  ];

}
