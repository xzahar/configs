vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})

require("rose-pine").setup({
    styles = {
        bold = true,
        italic = false,
        transparency = true,
    },
})
