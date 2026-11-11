-- run build steps that lazy.nvim used to handle via `build`/`run` fields
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(args)
		local spec = args.data.spec
		local kind = args.data.kind
		if not spec or (kind ~= "install" and kind ~= "update") then
			return
		end

		if spec.name == "LuaSnip" then
			vim.system({ "make", "install_jsregexp" }, { cwd = args.data.path }):wait()
		elseif spec.name == "nvim-treesitter" then
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	"https://github.com/folke/which-key.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/williamboman/mason.nvim",
	"https://github.com/williamboman/mason-lspconfig.nvim",
	"https://github.com/rafamadriz/friendly-snippets",
	"https://github.com/L3MON4D3/LuaSnip",

	"https://github.com/hrsh7th/nvim-cmp", -- Autocompletion plugin
	"https://github.com/hrsh7th/cmp-buffer", -- Autocompletion source
	"https://github.com/hrsh7th/cmp-path", -- Autocompletion source
	"https://github.com/hrsh7th/cmp-nvim-lsp", -- Autocompletion source
	"https://github.com/hrsh7th/cmp-nvim-lua", -- Autocompletion source
	"https://github.com/hrsh7th/cmp-cmdline", -- Autocompletion source
	"https://github.com/saadparwaiz1/cmp_luasnip", -- Snippets src for nvim-cmp
	"https://github.com/onsails/lspkind.nvim",
	"https://github.com/stevearc/oil.nvim",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	"https://github.com/nvim-tree/nvim-web-devicons",

	{ src = "https://github.com/olimorris/onedarkpro.nvim" },

	-- autopairs for closing brackets
	"https://github.com/windwp/nvim-autopairs",

	-- Git stuff
	"https://github.com/tpope/vim-fugitive",
	"https://github.com/sodapopcan/vim-twiggy", -- improved git branch view

	-- Commenting
	"https://github.com/numToStr/Comment.nvim",

	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/folke/neodev.nvim", -- for vim.api autocompletion within lua
	"https://github.com/lewis6991/gitsigns.nvim", -- for git decorations
	"https://github.com/j-hui/fidget.nvim",
	{ src = "https://github.com/utilyre/barbecue.nvim", name = "barbecue" },
	"https://github.com/SmiteshP/nvim-navic",
	"https://github.com/nvimtools/none-ls.nvim",
	"https://github.com/mfussenegger/nvim-lint",

	-- for dev purposes
	"https://github.com/kristoferfannar/urlopen.nvim",

	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/lsig/messenger.nvim",
	"https://github.com/lervag/vimtex",
	{ src = "https://github.com/MeanderingProgrammer/markdown.nvim", name = "render-markdown" },
	"https://github.com/norcalli/nvim-colorizer.lua",
	"https://github.com/aznhe21/actions-preview.nvim",
	"https://github.com/petertriho/nvim-scrollbar",
})
