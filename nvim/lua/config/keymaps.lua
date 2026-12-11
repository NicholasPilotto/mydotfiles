-- Layout IT: niente mapping con [ ] { } \ ~ (richiedono Option). Nessun Alt-map.
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><Esc>", { desc = "Salva" })

-- finestre / buffer
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Buffer prec" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Buffer succ" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Chiudi buffer" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Esci" })

-- editing
map("v", "<", "<gv")
map("v", ">", ">gv")
map("v", "J", ":m '>+1<cr>gv=gv", { silent = true })
map("v", "K", ":m '<-2<cr>gv=gv", { silent = true })

-- diagnostics senza [ ]
map("n", "<leader>j", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Diagnostic succ" })
map("n", "<leader>k", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Diagnostic prec" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Diagnostic float" })

-- toggle
map("n", "<leader>us", function() vim.wo.spell = not vim.wo.spell end, { desc = "Spellcheck" })
map("n", "<leader>ul", function() vim.wo.list = not vim.wo.list end, { desc = "Caratteri nascosti" })
map("n", "<leader>uw", function() vim.wo.wrap = not vim.wo.wrap end, { desc = "Wrap" })
map("n", "<leader>uf", function()
  vim.g.autoformat = not (vim.g.autoformat ~= false)
  vim.notify("Autoformat " .. (vim.g.autoformat and "ON" or "OFF"))
end, { desc = "Autoformat on save" })
