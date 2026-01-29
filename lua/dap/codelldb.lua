local dap = require("dap")

local mason = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/"
local codelldb = mason .. "adapter/codelldb"

dap.adapters.lldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = codelldb,
    args = { "--port", "${port}" },
  },
}

local function pick_executable(default)
  return function()
    return vim.fn.input("Path to executable: ", default, "file")
  end
end

dap.configurations.cpp = {
  {
    name = "Launch C/C++",
    type = "lldb",
    request = "launch",
    program = pick_executable(vim.fn.getcwd() .. "/"),
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
}

dap.configurations.c = dap.configurations.cpp

dap.configurations.rust = {
  {
    name = "Launch Rust",
    type = "lldb",
    request = "launch",
    program = pick_executable(vim.fn.getcwd() .. "/target/debug/"),
    cwd = "${workspaceFolder}",
    args = function()
      return vim.fn.split(vim.fn.input("Args: "), " ", true)
    end,
  },
}
