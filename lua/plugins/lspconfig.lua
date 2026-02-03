return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = {
      automatic_enable = true,
      ensure_installed = {
        "clangd",
        "lua_ls",
        "vtsls",
        "svelte",
        -- "eslint",
        -- "denols",
        "jsonls",
        "tailwindcss",
        "zls",
        "rust_analyzer",
        "pyright",
      },
    },
  },
}
