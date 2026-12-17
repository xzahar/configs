vim.pack.add { "https://github.com/obsidian-nvim/obsidian.nvim" }

require("obsidian").setup{
	picker = {
	    name = "telescope.nvim"
	},
	legacy_commands = false, -- this will be removed in 4.0.0
	workspaces = {
		{
	      name = "personal",
	      path = "~/Vaults/personal",
	    },
	},
	conceallevel = 1,
}

