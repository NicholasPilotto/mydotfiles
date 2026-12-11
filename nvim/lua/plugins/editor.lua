return {
  -- fzf
  {
    "ibhagwan/fzf-lua",
    dependencies = "nvim-tree/nvim-web-devicons",
    cmd = "FzfLua",
    opts = { fzf_colors = true },
    config = function(_, opts)
      local fzf = require("fzf-lua")
      fzf.setup(opts)
      fzf.register_ui_select()
    end,
    keys = {
      { "<leader><space>", "<cmd>FzfLua files<cr>", desc = "File" },
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "File" },
      { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
      { "<leader>fw", "<cmd>FzfLua grep_cword<cr>", desc = "Parola sotto cursore" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffer" },
      { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recenti" },
      { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
      { "<leader>fk", "<cmd>FzfLua keymaps<cr>", desc = "Keymap" },
      { "<leader>fd", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Diagnostics" },
      { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Simboli file" },
      { "<leader>fS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Simboli workspace" },
      { "<leader>fR", "<cmd>FzfLua resume<cr>", desc = "Riprendi" },
      { "<leader>gl", "<cmd>FzfLua git_bcommits<cr>", desc = "Log file" },
      { "<leader>gL", "<cmd>FzfLua git_commits<cr>", desc = "Log repo" },
    },
  },

  -- file explorer
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = { default_file_explorer = false, view_options = { show_hidden = true } },
    keys = { { "-", "<cmd>Oil<cr>", desc = "Oil (cartella corrente)" } },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    lazy = false, -- necessario per aprire le cartelle (nvim .) con neo-tree
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
    opts = {
      enable_git_status = true,
      enable_diagnostics = true,
      popup_border_style = "rounded",
      window = { position = "left", width = 34 },
      default_component_configs = {
        indent = { with_markers = true, indent_marker = "│", last_indent_marker = "└", highlight = "NeoTreeIndentMarker", with_expanders = true },
        icon = { folder_closed = "", folder_open = "", folder_empty = "󰜌" },
        name = { trailing_slash = false, use_git_status_colors = true },
        diagnostics = {
          symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
          highlights = {
            error = "DiagnosticSignError", warn = "DiagnosticSignWarn",
            info = "DiagnosticSignInfo", hint = "DiagnosticSignHint",
          },
        },
        git_status = {
          symbols = {
            added = "", modified = "", deleted = "", renamed = "󰁕",
            untracked = "", ignored = "", unstaged = "󰄱", staged = "", conflict = "",
          },
        },
      },
      filesystem = {
        hijack_netrw_behavior = "open_default",
        follow_current_file = { enabled = true },
        filtered_items = { hide_dotfiles = false, hide_gitignored = false },
      },
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Albero file" },
      { "<leader>E", "<cmd>Neotree focus reveal<cr>", desc = "Focus albero sul file corrente" },
    },
  },

  -- git
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 300 },
      current_line_blame_formatter = "<author>, <author_time:%d/%m/%Y> · <summary>",
      on_attach = function(buf)
        local gs = require("gitsigns")
        local function m(mode, l, r, d) vim.keymap.set(mode, l, r, { buffer = buf, desc = d }) end
        m("n", "<leader>gj", function() gs.nav_hunk("next") end, "Hunk succ")
        m("n", "<leader>gk", function() gs.nav_hunk("prev") end, "Hunk prec")
        m("n", "<leader>gp", gs.preview_hunk_inline, "Preview hunk")
        m("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame completo riga")
        m("n", "<leader>gB", gs.blame, "Blame file")
        m("n", "<leader>gt", gs.toggle_current_line_blame, "Toggle blame inline")
        m("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
        m("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
        m("v", "<leader>gs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selezione")
        m("v", "<leader>gr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selezione")
        m("n", "<leader>gS", gs.stage_buffer, "Stage file")
        m({ "o", "x" }, "ih", gs.select_hunk, "Hunk (textobject)")
      end,
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff repo" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Storia file" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Storia repo" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Chiudi diff" },
    },
  },

  -- commenti: gc/gcc nativi, qui solo commentstring corretto in file misti (TSX, HTML+JS...)
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    event = "VeryLazy",
    init = function() vim.g.skip_ts_context_commentstring_module = true end,
    config = function()
      require("ts_context_commentstring").setup({ enable_autocmd = false })
      local get_option = vim.filetype.get_option
      vim.filetype.get_option = function(ft, option)
        return option == "commentstring"
            and require("ts_context_commentstring.internal").calculate_commentstring()
            or get_option(ft, option)
      end
    end,
  },

  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- outline simboli (LSP/treesitter, anche heading Markdown/Typst)
  {
    "stevearc/aerial.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      backends = { "lsp", "treesitter", "markdown" },
      layout = { default_direction = "right", min_width = 30 },
      show_guides = true,
      filter_kind = false,
      attach_mode = "global",
    },
    keys = { { "<leader>co", "<cmd>AerialToggle! right<cr>", desc = "Outline" } },
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics buffer" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix" },
    },
  },
}
