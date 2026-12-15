-- display numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4

-- highlight current line
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

-- appearance
vim.opt.background = "dark"
vim.opt.termguicolors = false
vim.cmd.colorscheme("vim")

-- current line number colour
vim.api.nvim_set_hl(0, "LineNr", {
  ctermfg = 8,
})

vim.api.nvim_set_hl(0, "CursorLineNr", {
  ctermfg = 4,
  bold = true,
})
