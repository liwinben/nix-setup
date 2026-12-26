{ config, pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    settings = {
      opener.play = [
        { run = "mpv %s1"; orphan = true; for = "unix"; }
      ];
      open.prepend_rules = [
        { mime = "video/*"; use = "play"; }
        { url = "*.mkv"; use = "play"; }
      ];
    };
  };
}
