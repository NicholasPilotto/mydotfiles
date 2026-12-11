return {
  -- markdown renderizzato in-buffer
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  -- typst: live preview nel browser (tinymist LSP via mason)
  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    build = function() require("typst-preview").update() end,
    opts = {},
    keys = { { "<leader>cp", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "Typst preview" } },
  },
}
