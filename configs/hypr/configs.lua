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
      active_border = { colors = { "rgba(89b4faff)", "rgba(b4befeff)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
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
