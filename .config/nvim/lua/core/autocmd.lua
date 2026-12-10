--Подсветка при копировании
local ag = vim.api.nvim_create_augroup

local highlight_group = ag('YankHighlight', { clear = true })

vim.api.nvim_create_autocmd('TextYankPost', {
	pattern = '*',
	callback = function()
		vim.highlight.on_yank({ timeout = 185 })
	end,
	group = highlight_group,
})

