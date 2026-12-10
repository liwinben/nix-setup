hl.on("hyprland.start", function()
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("sleep 0.5 && awww img /home/liwin/nix-setup/wallpapers/Beach_desktop.png")
end)
-- natural scroll
hl.config({
  input = {
    touchpad = {
      natural_scroll = true,
    },
  },
})

-- rounded borders
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
  },

  decoration = {
    rounding = 10,
  },
})
