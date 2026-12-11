return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "macchiato",
      custom_highlights = function(c)
        return {
          NeoTreeGitIgnored = { fg = c.overlay0 },
          NeoTreeDotfile = { fg = c.overlay0 },
          NeoTreeHiddenByName = { fg = c.overlay0 },
        }
      end,
      integrations = {
        aerial = true,
        blink_cmp = true,
        dap = true,
        dap_ui = true,
        fzf = true,
        gitsigns = true,
        mason = true,
        native_lsp = { enabled = true },
        neotree = true,
        noice = true,
        treesitter_context = true,
        flash = true,
        mini = { enabled = true },
        render_markdown = true,
        snacks = true,
        treesitter = true,
        trouble = true,
        which_key = true,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- toast, dashboard, indent guides, input, bigfile
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 900,
    opts = {
      notifier = { enabled = true, timeout = 3000 },
      input = { enabled = true },
      indent = { enabled = true },
      bigfile = { enabled = true },
      scratch = { enabled = true },
      quickfile = { enabled = true },
      dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "File", action = ":FzfLua files" },
            { icon = " ", key = "g", desc = "Grep", action = ":FzfLua live_grep" },
            { icon = " ", key = "r", desc = "Recenti", action = ":FzfLua oldfiles" },
            { icon = " ", key = "e", desc = "Explorer", action = ":Oil" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "m", desc = "Mason", action = ":Mason" },
            { icon = " ", key = "q", desc = "Esci", action = ":qa" },
          },
        },
      },
    },
    keys = {
      { "<leader>fn", function() Snacks.notifier.show_history() end, desc = "Storico notifiche" },
      { "<leader>.", function() Snacks.scratch() end, desc = "Scratch buffer" },
      { "<leader>fz", function() Snacks.scratch.select() end, desc = "Scegli scratch" },
      { "<leader>un", function() Snacks.notifier.hide() end, desc = "Nascondi notifiche" },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      local function lsp_names()
        local n = vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 }))
        return #n > 0 and (" " .. table.concat(n, ",")) or ""
      end
      local function formatters()
        local ok, conform = pcall(require, "conform")
        if not ok then return "" end
        local f = vim.tbl_map(function(x) return x.name end, conform.list_formatters(0))
        return #f > 0 and ("󰉼 " .. table.concat(f, ",")) or ""
      end
      local function dap_status()
        local ok, dap = pcall(require, "dap")
        return ok and dap.status() ~= "" and (" " .. dap.status()) or ""
      end
      local function indent() return (vim.bo.expandtab and "␣" or "⇥") .. vim.bo.shiftwidth end
      return {
        options = { theme = "catppuccin-macchiato", globalstatus = true, component_separators = "", section_separators = "" },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff" },
          lualine_c = { { "filename", path = 1 }, "diagnostics" },
          lualine_x = { dap_status, lsp_names, formatters },
          lualine_y = { "encoding", indent, "filetype" },
          lualine_z = { "progress", "location", function() return os.date("%H:%M") end },
        },
        extensions = { "oil", "neo-tree", "trouble", "mason", "lazy", "fzf" },
      }
    end,
  },

  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = function()
      return {
        highlights = require("catppuccin.special.bufferline").get_theme(),
        options = { diagnostics = "nvim_lsp", always_show_bufferline = false },
      }
    end,
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      win = { no_overlap = true, border = "rounded", col = math.huge, row = math.huge, width = { min = 40, max = 60 } },
      spec = {
        { "<leader>S", group = "sessione" },
        { "<leader>o", group = "task" },
        { "<leader>t", group = "test" },
        { "<leader>r", group = "refactor" },
        { "<leader>m", group = "salta a funzione/classe" },
        { "gs", group = "surround" },
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>d", group = "debug" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>u", group = "toggle" },
        { "<leader>x", group = "trouble" },
      },
    },
  },
}
