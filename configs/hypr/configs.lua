local colors = dofile(os.getenv("HOME") .. "/.config/theme/colors-hyprland.lua")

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
    col = {
      active_border = { colors = { colors.color4, colors.color5 }, angle = 45 },
      inactive_border = colors.color8,
    },
  },

  decoration = {
    rounding = 10,
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      new_optimizations = true,
    },
  },
})
