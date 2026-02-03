return {
  {
    "norcalli/nvim-colorizer.lua",
    config = function()
      vim.opt.termguicolors = true
      require("colorizer").setup({
        "*",
        css = { rgb_fn = true },
      })
    end,
  },
  -- {
  --   'shaunsingh/nord.nvim',
  --   config = function()
  --     vim.cmd [[colorscheme nord]]
  --   end
  -- },
}
