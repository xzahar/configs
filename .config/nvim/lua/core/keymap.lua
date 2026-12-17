--source для этого файла
vim.keymap.set("n", "<leader>so", ":source %<CR>")

--Вызов netrw
--vim.keymap.set("n", "<leader>e", ":Explore<CR>")

--Форматирование файла с помощью lsp
local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", opts)

--Добавление строки
vim.keymap.set("n", "<leader>nn", ":normal o<CR>")

--Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })

--functions
local lorem_text =
[[Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.]]
vim.keymap.set('n', '<leader>li', function()
	local lines = vim.split(lorem_text, '\n', { plain = true })
	vim.api.nvim_put(lines, 'l', true, true)
	vim.cmd('normal! gq`]')
	vim.cmd('normal! `]')
end, { desc = 'Вставить Lorem Ipsum' })

--Вызов Mason
vim.keymap.set("n", "<leader>mas", ":Mason<CR>")

--Вызов yazi
vim.keymap.set({ "n", "v" }, "<leader>e", "<cmd>Yazi<cr>", { desc = 'Open yazi at the current file' })
vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    require("yazi").setup({
      open_for_directories = true,
    })
  end,
})

