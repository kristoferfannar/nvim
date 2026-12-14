-- native LSP completion (replaces nvim-cmp); LSP attach + autotrigger is wired
-- up in mason.lua via `vim.lsp.completion.enable(..., { autotrigger = true })`
vim.o.completeopt = "menuone,noselect,fuzzy,popup"
vim.o.pumheight = 10

vim.keymap.set("i", "<C-f>", function()
	vim.lsp.completion.get()
end, { desc = "Trigger LSP completion" })

vim.keymap.set("i", "<C-j>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-n>"
	end
	return "<C-j>"
end, { expr = true })

vim.keymap.set("i", "<C-k>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-p>"
	end
	return "<C-k>"
end, { expr = true })

-- <C-y> already confirms the selected completion natively, no mapping needed
