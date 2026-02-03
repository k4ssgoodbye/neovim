-- telescope.nvim
-- return {
-- 	{
-- 		"nvim-telescope/telescope.nvim",
-- 		tag = "0.1.8",
-- 		-- branch = "0.1.x",
-- 		dependencies = {
-- 			"nvim-lua/plenary.nvim",
-- 			{
-- 				"nvim-telescope/telescope-fzf-native.nvim",
-- 				build = "make",
-- 				config = function()
-- 					-- require("telescope").load_extension("fzf_native")
-- 				end,
-- 				-- build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release",
-- 			},
-- 		},
-- 		config = function()
-- 			require("telescope").setup({
-- 				defaults = {
-- 					preview = {
-- 						treesitter = false,
-- 					},
-- 					border = {
-- 						prompt = { 1, 1, 1, 1 },
-- 						results = { 1, 1, 1, 1 },
-- 						preview = { 1, 1, 1, 1 },
-- 					},
-- 					borderchars = {
-- 						prompt = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
-- 						results = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
-- 						preview = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
-- 					},
-- 				},
-- 				extensions = {
-- 					fzf = {
-- 						fuzzy = true, -- false will only do exact matching
-- 						override_generic_sorter = true, -- override the generic sorter
-- 						override_file_sorter = true, -- override the file sorter
-- 						case_mode = "smart_case",
-- 					},
-- 				},
-- 				pickers = {
-- 					colorscheme = {
-- 						enable_preview = true,
-- 					},
-- 					find_files = {
-- 						hidden = true,
-- 						find_command = {
-- 							"rg",
-- 							"--files",
-- 							"--glob",
-- 							"!{.git/*,.next/*,.svelte-kit/*,target/*,node_modules/*}",
-- 							"--path-separator",
-- 							"/",
-- 						},
-- 					},
-- 				},
-- 			})
--
-- 			-- require("telescope").load_extension("fzf")
-- 			-- require("telescope").load_extension("zoxide")
-- 			-- telescope setup
-- 			local builtin = require("telescope.builtin")
-- 			vim.keymap.set("n", "<leader>jk", ":Telescope find_files<CR>", {})
-- 			vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
-- 			vim.keymap.set("n", "<leader>fb", ":Telescope file_browser<cr>", {})
-- 			vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
-- 			vim.keymap.set("n", "<leader>fd", builtin.diagnostics, {})
-- 			vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols, {})
-- 			vim.keymap.set("n", "<leader>ws", builtin.lsp_workspace_symbols, {})
-- 			vim.keymap.set("n", "<leader>fz", ":Telescope zoxide list<CR>", {})
-- 			vim.keymap.set("n", "<leader>fv", builtin.help_tags, {})
-- 			vim.keymap.set("n", "<leader>fp", builtin.builtin, {})
--
-- 			vim.keymap.set(
-- 				"n",
-- 				"<leader>jk",
-- 				"<cmd>lua require'telescope.builtin'.find_files({ find_command = {'rg', '--files', '--hidden', '-g', '!.git' }})<cr>",
-- 				{}
-- 			)
-- 		end,
-- 	},
-- 	{
-- 		"jvgrootveld/telescope-zoxide",
-- 		config = function() end,
-- 	},
-- 	{
-- 		"nvim-telescope/telescope-ui-select.nvim",
-- 		config = function()
-- 			require("telescope").load_extension("ui-select")
-- 		end,
-- 		opts = {
-- 			extensions = {
-- 				["ui-select"] = {
-- 					require("telescope.themes").get_dropdown({
-- 						-- even more opts
-- 					}),
--
-- 					-- pseudo code / specification for writing custom displays, like the one
-- 					-- for "codeactions"
-- 					-- specific_opts = {
-- 					--   [kind] = {
-- 					--     make_indexed = function(items) -> indexed_items, width,
-- 					--     make_displayer = function(widths) -> displayer
-- 					--     make_display = function(displayer) -> function(e)
-- 					--     make_ordinal = function(e) -> string
-- 					--   },
-- 					--   -- for example to disable the custom builtin "codeactions" display
-- 					--      do the following
-- 					--   codeactions = false,
-- 					-- }
-- 				},
-- 			},
-- 		},
-- 	},
-- 	-- {
-- 	-- 	"aznhe21/actions-preview.nvim",
-- 	-- 	config = function()
-- 	-- 		vim.keymap.set({ "v", "n" }, "ca", require("actions-preview").code_actions)
-- 	-- 	end,
-- 	-- 	opts = {
-- 	-- 		backend = { "telescope", "minipick", "snacks", "nui" },
-- 	-- 	},
-- 	-- },
-- }
return {

  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    opts = {
      defaults = {
        preview = {
          treesitter = false,
        },
        border = {
          prompt = { 1, 1, 1, 1 },
          results = { 1, 1, 1, 1 },
          preview = { 1, 1, 1, 1 },
        },
        borderchars = {
          prompt = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
          results = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
          preview = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
        },
      },
      extensions = {
        fzf = {
          fuzzy = true,                   -- false will only do exact matching
          override_generic_sorter = true, -- override the generic sorter
          override_file_sorter = true,    -- override the file sorter
          case_mode = "smart_case",
        },
      },
      pickers = {
        colorscheme = {
          enable_preview = true,
        },
        find_files = {
          hidden = true,
          find_command = {
            "rg",
            "--files",
            "--glob",
            "!{.git/*,.next/*,.svelte-kit/*,target/*,node_modules/*}",
            "--path-separator",
            "/",
          },
        },
      },
    },
  },
  -- {
  --   "nvim-telescope/telescope-ui-select.nvim",
  --   config = function()
  --     require("telescope").load_extension("ui-select")
  --     local builtin = require("telescope.builtin")
  --     vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
  --     vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
  --     vim.keymap.set("n", "<leader>fb", ":Telescope file_browser<cr>", {})
  --   end,
  --   opts = {
  --     extensions = {
  --       ["ui-select"] = {
  --         require("telescope.themes").get_dropdown({
  --           -- even more opts
  --         }),
  --
  --         -- pseudo code / specification for writing custom displays, like the one
  --         -- for "codeactions"
  --         -- specific_opts = {
  --         --   [kind] = {
  --         --     make_indexed = function(items) -> indexed_items, width,
  --         --     make_displayer = function(widths) -> displayer
  --         --     make_display = function(displayer) -> function(e)
  --         --     make_ordinal = function(e) -> string
  --         --   },
  --         --   -- for example to disable the custom builtin "codeactions" display
  --         --      do the following
  --         --   codeactions = false,
  --         -- }
  --       },
  --     },
  --   },
  -- },
}
