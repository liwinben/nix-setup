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

-- cursor appearance
vim.opt.guicursor = "n-v-c:hor20,i-ci:ver25,r-cr:hor20,o:hor50"

-- syntax colors
vim.api.nvim_set_hl(0, "Comment", { ctermfg = 8 })
vim.api.nvim_set_hl(0, "String", { ctermfg = 2 })
vim.api.nvim_set_hl(0, "Function", { ctermfg = 4 })
vim.api.nvim_set_hl(0, "Keyword", { ctermfg = 5 })
vim.api.nvim_set_hl(0, "Number", { ctermfg = 3 })
vim.api.nvim_set_hl(0, "Boolean", { ctermfg = 3 })
vim.api.nvim_set_hl(0, "Type", { ctermfg = 6 })
vim.api.nvim_set_hl(0, "Identifier", { ctermfg = 7 })

-- bracket fix
vim.api.nvim_set_hl(0, "MatchParen", {
    ctermfg = 4,
    bold = true,
    underline = true,
})

-- Statusline colours
vim.api.nvim_set_hl(0, "StatusLine", {
    ctermfg = 5,
    bold = true,
})

vim.api.nvim_set_hl(0, "StatusLineNC", {
    ctermfg = 8,
})

-- remove tilde sign
vim.opt.fillchars:append({ eob = " " })

-- undo history
vim.opt.undofile = true
