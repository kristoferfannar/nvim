-- native LSP completion (replaces nvim-cmp); LSP attach + autotrigger is wired
-- up in mason.lua via `vim.lsp.completion.enable(..., { autotrigger = true })`
vim.o.completeopt = "menuone,noselect,fuzzy,popup"
vim.o.pumheight = 10

vim.keymap.set("i", "<C-f>", function()
	vim.lsp.completion.get()
end, { desc = "Trigger LSP completion" })

vim.keymap.set("i", "<Tab>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-n>"
	end
	return "<Tab>"
end, { expr = true })

vim.keymap.set("i", "<S-Tab>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-p>"
	end
	return "<S-Tab>"
end, { expr = true })

vim.keymap.set("i", "<CR>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-y>"
	end
	return "<CR>"
end, { expr = true })
