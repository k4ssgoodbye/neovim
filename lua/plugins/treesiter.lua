return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    branch = "master",
    config = function()
      local configs = require("nvim-treesitter.configs")
      configs.setup({
        highlight = { enable = true },
        indent = { enable = true },
        auto_tag = { enable = true },
        auto_install = true,
        -- ensure_installed = "all",
      })
    end,
}
