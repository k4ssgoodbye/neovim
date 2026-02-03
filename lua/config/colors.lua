-- vim.cmd.colorscheme("monochrome")
-- vim.cmd.colorscheme("beige")
-- vim.cmd.colorscheme("custom")
-- vim.cmd.colorscheme("black")
vim.cmd.colorscheme("monopurple")

-- Normal UI
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })

--Telescope
vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { bg = "none" })

-- Remove background from NvimTree and its UI elements
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", { bg = "none", fg = "#444444" }) -- optional, customize
-- Diagnostic
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none", fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "DiagnosticSignError", { bg = "none", fg = "#f7768e" })
vim.api.nvim_set_hl(0, "DiagnosticSignWarn", { bg = "none", fg = "#e0af68" })
vim.api.nvim_set_hl(0, "DiagnosticSignInfo", { bg = "none", fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "DiagnosticSignHint", { bg = "none", fg = "#9ece6a" })
-- Error (red)
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", {
  fg = "#F7768E",
  bg = "none",
})

-- Warning (yellow)
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn", {
  fg = "#e0af68",
  bg = "none",
})

-- Info (blue)
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo", {
  fg = "#7AA2F7",
  bg = "none",
})

-- Hint (cyan)
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint", {
  fg = "#1ABC9C",
  bg = "none",
})
