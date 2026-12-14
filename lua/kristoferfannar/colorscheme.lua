require("onedarkpro").setup({
	colors = {
		git_add = "#98c379",
	},
})

vim.cmd([[colorscheme onedark]])

-- onedarkpro only themes Pmenu/PmenuSel for native completion; add the
-- kind/extra/match groups it leaves undefined so the popup isn't flat white
vim.api.nvim_set_hl(0, "PmenuKind", { fg = "#c678dd", bg = "#2c323c" })
vim.api.nvim_set_hl(0, "PmenuKindSel", { fg = "#c678dd", bg = "#3e4451" })
vim.api.nvim_set_hl(0, "PmenuExtra", { fg = "#5c6370", bg = "#2c323c" })
vim.api.nvim_set_hl(0, "PmenuExtraSel", { fg = "#abb2bf", bg = "#3e4451" })
vim.api.nvim_set_hl(0, "PmenuMatch", { fg = "#61afef", bg = "#2c323c", bold = true })
vim.api.nvim_set_hl(0, "PmenuMatchSel", { fg = "#61afef", bg = "#3e4451", bold = true })

-- inlay hint highlighting
function InlayHighlight()
	if vim.lsp.inlay_hint.is_enabled({}) then
		vim.cmd([[highlight LspInlayHint guifg=#757880 guibg=#313234]])
	end
end

return InlayHighlight
