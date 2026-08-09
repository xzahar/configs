--source для этого файла
vim.keymap.set("n", "<leader>so", ":source %<CR>")

--Вызов netrw
vim.keymap.set("n", "<leader>e", ":Explore<CR>")

--Форматирование файла с помощью lsp
local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", opts)

--Добавление строки
vim.keymap.set("n", "<leader>nn", ":normal o<CR>")

--Telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })


