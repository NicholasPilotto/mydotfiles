return {
  -- salto veloce: s + 2 lettere, S = treesitter
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
    },
  },

  -- surround: gsa (aggiungi), gsd (cancella), gsr (sostituisci); gsa non confligge con flash `s`
  {
    "echasnovski/mini.surround",
    event = "VeryLazy",
    opts = {
      mappings = {
        add = "gsa", delete = "gsd", replace = "gsr",
        find = "gsf", find_left = "gsF", highlight = "gsh", update_n_lines = "gsn",
      },
    },
  },

  -- sessioni
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>Ss", function() require("persistence").load() end, desc = "Ripristina sessione" },
      { "<leader>SS", function() require("persistence").select() end, desc = "Scegli sessione" },
      { "<leader>Sl", function() require("persistence").load({ last = true }) end, desc = "Ultima sessione" },
      { "<leader>Sd", function() require("persistence").stop() end, desc = "Non salvare sessione" },
    },
  },

  -- undotree: builtin in nvim 0.12
  {
    name = "undotree-builtin",
    dir = vim.fn.stdpath("config"),
    keys = {
      { "<leader>uu", function() vim.cmd.packadd("nvim.undotree"); require("undotree").open() end, desc = "Undotree" },
    },
  },

  -- cmdline / ricerca in popup centrale (toast restano a snacks.notifier)
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = "MunifTanjim/nui.nvim",
    opts = {
      presets = { command_palette = true, long_message_to_split = true, lsp_doc_border = true },
      notify = { enabled = false },
      lsp = { hover = { enabled = false }, signature = { enabled = false } },
    },
  },

  { "folke/todo-comments.nvim", event = "BufReadPost", dependencies = "nvim-lua/plenary.nvim", opts = {},
    keys = {
      { "<leader>ft", "<cmd>TodoFzfLua<cr>", desc = "TODO" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "TODO (trouble)" },
    } },

  { "nvim-treesitter/nvim-treesitter-context", event = "BufReadPost", opts = { max_lines = 3 },
    keys = { { "<leader>uc", "<cmd>TSContext toggle<cr>", desc = "Contesto sticky" } } },

  { "MagicDuck/grug-far.nvim", cmd = "GrugFar", opts = {},
    keys = { { "<leader>sr", "<cmd>GrugFar<cr>", mode = { "n", "v" }, desc = "Cerca/sostituisci progetto" } } },

  { "echasnovski/mini.ai", event = "VeryLazy", opts = { n_lines = 500 } },

  -- sposta blocchi/righe con Shift+frecce (niente Alt su layout IT)
  {
    "echasnovski/mini.move",
    event = "VeryLazy",
    opts = {
      mappings = {
        left = "<S-Left>", right = "<S-Right>", down = "<S-Down>", up = "<S-Up>",
        line_left = "<S-Left>", line_right = "<S-Right>", line_down = "<S-Down>", line_up = "<S-Up>",
      },
    },
  },

  -- rust: sostituisce rust_analyzer di lspconfig (escluso in lsp.lua)
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    lazy = false,
    init = function()
      vim.g.rustaceanvim = {
        server = { default_settings = { ["rust-analyzer"] = { check = { command = "clippy" } } } },
      }
    end,
  },
}
