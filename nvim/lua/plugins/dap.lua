return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
      "jay-babu/mason-nvim-dap.nvim",
    },
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "Debug continua" },
      { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Breakpoint" },
      { "<F10>", function() require("dap").step_over() end, desc = "Step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Breakpoint" },
      { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condizione: ")) end, desc = "Breakpoint condizionale" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Continua / avvia" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>dl", function() require("dap").run_last() end, desc = "Rilancia ultimo" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "REPL" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Termina" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "UI debug" },
      { "<leader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Valuta" },
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      dapui.setup()
      require("nvim-dap-virtual-text").setup()
      -- adapter + configurazioni default (codelldb: c/cpp/rust, delve: go, js: typescript)
      require("mason-nvim-dap").setup({
        ensure_installed = { "codelldb", "delve", "js" },
        handlers = {},
      })
      -- TypeScript/JS: js-debug-adapter (mason). TS lanciato con tsx (npm i -g tsx)
      dap.adapters["pwa-node"] = {
        type = "server", host = "localhost", port = "${port}",
        executable = { command = "js-debug-adapter", args = { "${port}" } },
      }
      for _, ft in ipairs({ "javascript", "typescript" }) do
        dap.configurations[ft] = {
          {
            type = "pwa-node", request = "launch", name = "Launch file",
            program = "${file}", cwd = "${workspaceFolder}",
            runtimeExecutable = ft == "typescript" and "tsx" or nil,
          },
          { type = "pwa-node", request = "attach", name = "Attach (processo)", processId = require("dap.utils").pick_process, cwd = "${workspaceFolder}" },
        }
      end
      -- C#: mason netcoredbg scarica asset osx-amd64 inesistente (404). Metti il binario a mano in PATH
      -- (github.com/Samsung/netcoredbg/releases) e lo usiamo da qui.
      if vim.fn.executable("netcoredbg") == 1 then
        dap.adapters.coreclr = { type = "executable", command = "netcoredbg", args = { "--interpreter=vscode" } }
        dap.configurations.cs = { {
          type = "coreclr", name = "Launch dll", request = "launch",
          program = function() return vim.fn.input("dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file") end,
        } }
      end
      dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui"] = function() dapui.close() end
      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
    end,
  },
}
