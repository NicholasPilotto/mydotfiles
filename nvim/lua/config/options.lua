local o = vim.opt

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.termguicolors = true
o.winborder = "rounded"
o.scrolloff = 8
o.splitright = true
o.splitbelow = true
o.showmode = false
o.confirm = true

o.clipboard = "unnamedplus"
o.undofile = true
o.swapfile = false
o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

o.updatetime = 200
o.timeoutlen = 300

o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

-- folding gestito da nvim-ufo
o.foldlevel = 99
o.foldlevelstart = 99

o.fillchars:append({ eob = " " }) -- niente "~" a fine buffer
o.list = true
o.listchars = { tab = "» ", space = "·", nbsp = "␣", extends = "›", precedes = "‹" } -- niente eol

o.spelllang = { "it", "en" }

vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  severity_sort = true,
  float = { border = "rounded" },
})
