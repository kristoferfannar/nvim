-- small, one-off plugin setups that lazy.nvim used to drive via `opts`/`config`
require("nvim-web-devicons").setup()
require("nvim-autopairs").setup({})
require("barbecue").setup({})
require("scrollbar").setup()
require("colorizer").setup()
require("render-markdown").setup({})
require("neodev").setup({})

require("urlopen")
require("messenger")

vim.g.vimtex_view_method = "sioyek"

vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		vim.cmd("call FugitiveDetect(getcwd())")
	end,
})
