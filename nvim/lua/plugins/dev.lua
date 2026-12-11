return {
  -- task runner (build, run, ...)
  {
    "stevearc/overseer.nvim",
    cmd = { "OverseerRun", "OverseerToggle", "OverseerTaskAction" },
    opts = {},
    keys = {
      { "<leader>or", "<cmd>OverseerRun<cr>", desc = "Lancia task" },
      { "<leader>ot", "<cmd>OverseerToggle<cr>", desc = "Pannello task" },
      { "<leader>oa", "<cmd>OverseerTaskAction<cr>", desc = "Azione task" },
    },
  },

  -- test: rust (rustaceanvim), go, c#, ts/js (jest). C/C++ senza adapter.
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "fredrikaverpil/neotest-golang",
      "Issafalcon/neotest-dotnet",
      "nvim-neotest/neotest-jest",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("rustaceanvim.neotest"),
          require("neotest-golang"),
          require("neotest-dotnet"),
          require("neotest-jest")({}),
        },
      })
    end,
    keys = {
      { "<leader>tr", function() require("neotest").run.run() end, desc = "Test più vicino" },
      { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test file" },
      { "<leader>tl", function() require("neotest").run.run_last() end, desc = "Ultimo test" },
      { "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug test" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Sommario" },
      { "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Output test" },
      { "<leader>tO", function() require("neotest").output_panel.toggle() end, desc = "Pannello output" },
    },
  },

  -- refactoring (estrai/inline)
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    cmd = "Refactor",
    opts = {},
    keys = {
      -- extract_*: scrivi il nome e Invio (to_file: file e nome)
      { "<leader>re", ":Refactor extract_func ", mode = "x", desc = "Estrai funzione" },
      { "<leader>rv", ":Refactor extract_var ", mode = "x", desc = "Estrai variabile" },
      { "<leader>rf", ":Refactor extract_func_to_file ", mode = "x", desc = "Estrai in file" },
      { "<leader>ri", ":Refactor inline_var<cr>", mode = { "n", "x" }, desc = "Inline variabile" },
      { "<leader>rI", ":Refactor inline_func<cr>", mode = { "n", "x" }, desc = "Inline funzione" },
    },
  },

  -- folding migliore
  {
    "kevinhwang91/nvim-ufo",
    dependencies = "kevinhwang91/promise-async",
    event = "BufReadPost",
    opts = { provider_selector = function() return { "treesitter", "indent" } end },
    keys = {
      { "zR", function() require("ufo").openAllFolds() end, desc = "Apri tutti i fold" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "Chiudi tutti i fold" },
      { "zK", function() require("ufo").peekFoldedLinesUnderCursor() end, desc = "Anteprima fold" },
    },
  },

  -- rename con anteprima live
  {
    "smjonas/inc-rename.nvim",
    cmd = "IncRename",
    opts = { input_buffer_type = "snacks" },
    keys = {
      { "<leader>cr", function() return ":IncRename " .. vim.fn.expand("<cword>") end, expr = true, desc = "Rename" },
    },
  },

  -- textobject treesitter: am/im funzione, ac/ic classe, al/il loop; mini.ai tiene f (chiamata), a (argomento)
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require("nvim-treesitter-textobjects").setup({ select = { lookahead = true }, move = { set_jumps = true } })
      local sel = function(q) return function() require("nvim-treesitter-textobjects.select").select_textobject(q, "textobjects") end end
      local mv = require("nvim-treesitter-textobjects.move")
      local map = vim.keymap.set
      map({ "x", "o" }, "am", sel("@function.outer"), { desc = "Funzione" })
      map({ "x", "o" }, "im", sel("@function.inner"), { desc = "Corpo funzione" })
      map({ "x", "o" }, "ac", sel("@class.outer"), { desc = "Classe" })
      map({ "x", "o" }, "ic", sel("@class.inner"), { desc = "Corpo classe" })
      map({ "x", "o" }, "al", sel("@loop.outer"), { desc = "Loop" })
      map({ "x", "o" }, "il", sel("@loop.inner"), { desc = "Corpo loop" })
      -- salti senza [ ] (layout IT)
      map({ "n", "x", "o" }, "<leader>mn", function() mv.goto_next_start("@function.outer", "textobjects") end, { desc = "Funzione succ" })
      map({ "n", "x", "o" }, "<leader>mp", function() mv.goto_previous_start("@function.outer", "textobjects") end, { desc = "Funzione prec" })
      map({ "n", "x", "o" }, "<leader>mN", function() mv.goto_next_start("@class.outer", "textobjects") end, { desc = "Classe succ" })
      map({ "n", "x", "o" }, "<leader>mP", function() mv.goto_previous_start("@class.outer", "textobjects") end, { desc = "Classe prec" })
    end,
  },
}
