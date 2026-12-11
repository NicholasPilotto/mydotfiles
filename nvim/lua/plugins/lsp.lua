return {
  -- treesitter (branch main: richiede tree-sitter-cli, `brew install tree-sitter-cli`)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "c", "cpp", "rust", "go", "gomod", "gosum", "c_sharp",
        "typescript", "tsx", "javascript", "css", "html", "typst",
        "markdown", "markdown_inline", "lua", "vim", "vimdoc", "query",
        "json", "yaml", "toml", "bash", "regex", "comment",
      })
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- installer LSP / DAP / formatter
  { "mason-org/mason.nvim", cmd = "Mason", build = ":MasonUpdate", opts = {}, keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } } },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- completion capabilities per tutti i server
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim", "Snacks" } } } } })

      -- mason-lspconfig abilita automaticamente i server installati (vim.lsp.enable)
      -- rust_analyzer gestito da rustaceanvim
      require("mason-lspconfig").setup({
        automatic_enable = { exclude = { "rust_analyzer" } },
        ensure_installed = {
          "clangd", "rust_analyzer", "gopls", "omnisharp", "ts_ls",
          "cssls", "html", "tinymist", "marksman", "lua_ls",
        },
      })
      -- formatter + adapter debug
      require("mason-tool-installer").setup({
        ensure_installed = {
          "stylua", "goimports", "gofumpt", "prettier", "typstyle",
          "markdownlint-cli2", "golangci-lint", "eslint_d",
          "codelldb", "delve", "js-debug-adapter", -- netcoredbg: asset mason 404 su macOS, vedi dap.lua
        },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local function m(l, r, d) vim.keymap.set("n", l, r, { buffer = ev.buf, desc = d }) end
          -- default nvim 0.12: K hover, grn rename, gra code action, grr refs, gri impl, gO simboli, <C-s> signature (insert)
          m("gd", "<cmd>FzfLua lsp_definitions jump1=true<cr>", "Definizione")
          m("gD", vim.lsp.buf.declaration, "Dichiarazione")
          m("gy", "<cmd>FzfLua lsp_typedefs<cr>", "Type definition")
          m("grr", "<cmd>FzfLua lsp_references<cr>", "Riferimenti")
          m("<leader>ca", vim.lsp.buf.code_action, "Code action")
          m("<leader>ch", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, "Inlay hints")
        end,
      })
    end,
  },

  -- completion
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    dependencies = "rafamadriz/friendly-snippets",
    opts = {
      keymap = { preset = "enter" }, -- Invio accetta, C-space apri, C-n/C-p scorri, C-e chiudi
      completion = { documentation = { auto_show = true, auto_show_delay_ms = 200 } },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },

  -- formatting
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = { { "<leader>cf", function() require("conform").format({ lsp_format = "fallback" }) end, mode = { "n", "v" }, desc = "Formatta" } },
    opts = {
      -- c/cpp/rust/cs: formattati dall'LSP (clangd, rust-analyzer/rustfmt, omnisharp)
      formatters_by_ft = {
        lua = { "stylua" },
        go = { "goimports", "gofumpt" },
        typst = { "typstyle" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        markdown = { "prettier" },
      },
      format_on_save = function()
        if vim.g.autoformat == false then return end
        return { timeout_ms = 1500, lsp_format = "fallback" }
      end,
    },
  },

  -- linting (oltre alla diagnostica LSP)
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        markdown = { "markdownlint-cli2" },
        go = { "golangcilint" },
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        typescriptreact = { "eslint_d" },
      }
      local eslint_cfg = { "eslint.config.js", "eslint.config.mjs", "eslint.config.cjs", "eslint.config.ts",
        ".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json", ".eslintrc.yml" }
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        callback = function(ev)
          local names = lint.linters_by_ft[vim.bo[ev.buf].filetype] or {}
          -- eslint_d senza config nel progetto genera solo errori
          names = vim.tbl_filter(function(n)
            return n ~= "eslint_d" or vim.fs.find(eslint_cfg, { upward = true, path = vim.api.nvim_buf_get_name(ev.buf) })[1]
          end, names)
          if #names > 0 then lint.try_lint(names) end
        end,
      })
    end,
  },

  -- documentazione: genera docstring (Doxygen, rustdoc, godoc, XML-doc, TSDoc)
  {
    "danymat/neogen",
    cmd = "Neogen",
    opts = { snippet_engine = "nvim" },
    keys = { { "<leader>cn", "<cmd>Neogen<cr>", desc = "Genera doc" } },
  },
}
