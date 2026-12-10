hl.on("hyprland.start", function()
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("sleep 0.5 && awww img /home/liwin/nix-setup/wallpapers/Beach_desktop.png")
end)

local ok, colors = pcall(dofile, os.getenv("HOME") .. "/.config/hypr/colors.lua")
if not ok then
  colors = {
    primary = "rgba(8cc8f0ee)",
    secondary = "rgba(f2b8a2ee)",
    outline = "rgba(1e2d3daa)",
  }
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
      active_border = { colors = { colors.primary, colors.secondary }, angle = 45 },
      inactive_border = colors.outline,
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
