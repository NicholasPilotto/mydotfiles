local dap = require("dap")
local map = vim.keymap.set

map("n", "<Leader>dt", dap.toggle_breakpoint)
map("n", "<Leader>dc", dap.continue)
map("n", "<Leader>ds", dap.step_over)
map("n", "<Leader>di", dap.step_into)
map("n", "<Leader>do", dap.step_out)
map("n", "<Leader>dr", dap.repl.open)
map("n", "<Leader>dl", dap.run_last)

-- dap-ui keymaps use lazy require
map("n", "<Leader>du", function()
  require("dapui").toggle()
end)

map("n", "<Leader>de", function()
  require("dapui").eval()
end)

map("n", "<Leader>aw", function()
  local var = vim.fn.expand("<cword>")
  require("dapui").elements.watches.add(var)
end)
