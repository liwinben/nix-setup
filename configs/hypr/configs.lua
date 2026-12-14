local ok, colors = pcall(
    dofile,
    os.getenv("HOME") .. "/.config/theme/colors-hyprland.lua"
)

-- Wlogout blur
hl.layer_rule({
    match = { namespace = "logout_dialog" },
    blur = true,
    ignore_alpha = 0.2,
})

-- fallback colors
if not ok then
    colors = {
        color11 = "#89B4FA",
        color10 = "#B4BEFE",
        color8 = "#595959",
    }
end

-- convert HEX to RGBA
local function rgba(hex, alpha)
    return "rgba(" .. hex:gsub("#", "") .. (alpha or "ff") .. ")"
end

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
      active_border = {
        colors = {
            rgba(colors.color11),
            rgba(colors.color10),
        },
        angle = 45,
      },

    inactive_border = rgba(colors.color8, "aa"),
    },
  },

  decoration = {
    rounding = 10,
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      brightness = 0.6;
      new_optimizations = true,
    },
  },
})
