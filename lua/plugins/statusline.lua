return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "echasnovski/mini.icons" },
    config = function()
      require("lualine").setup({
        options = {
          icons_enabled = false,
          theme = "auto",
          component_separators = "",
          section_separators = "",
        },

        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch" },
          lualine_c = { "filename" },
          lualine_x = {
            function()
              local bufnr = vim.api.nvim_get_current_buf()
              local clients = vim.lsp.get_clients({ bufnr = bufnr })
              if next(clients) == nil then
                return vim.bo.fileformat .. " :: " .. vim.bo.filetype
              end
              local names = {}
              for _, client in pairs(clients) do
                table.insert(names, client.name)
              end
              local encoding = vim.o.fileencoding
              if encoding == "" then
                encoding = "none"
              end
              return table.concat(names, ", ")
                  .. " :: " .. encoding
                  .. " :: " .. vim.bo.fileformat
                  .. " :: " .. vim.bo.filetype
            end
          },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },
  -- {
  --   "nvim-lualine/lualine.nvim",
  --   dependencies = { "echasnovski/mini.icons" },
  --   config = function()
  --     require("lualine").setup({
  --       options = {
  --         icons_enabled = false,
  --         theme = "auto",
  --         component_separators = "",
  --         section_separators = "",
  --       },
  --
  --       sections = {
  --         lualine_a = { "mode" },
  --         lualine_b = { "branch" },
  --         lualine_c = { "filename" },
  --         lualine_x = {
  --           function()
  --             local encoding = vim.o.fileencoding
  --             if encoding == "" then
  --               return vim.bo.fileformat .. " :: " .. vim.bo.filetype
  --             else
  --               return encoding .. " :: " .. vim.bo.fileformat .. " :: " .. vim.bo.filetype
  --             end
  --           end,
  --         },
  --         lualine_y = { "progress" },
  --         lualine_z = { "location" },
  --       },
  --     })
  --   end,
  -- },
}
