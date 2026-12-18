return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
		"MunifTanjim/nui.nvim",
	},
	opts = {
		window = {
			position = "float",
		},
		filesystem = {
			filtered_items = {
				hide_dotfiles = false,
				hide_gitignored = false,
			},
			follow_current_file = {
				enabled = true,
			},
		},
		buffers = {
			follow_current_file = {
				enabled = true,
			},
		},
	},
	keys = {
		{ "<leader>e", "<cmd>Neotree toggle reveal<cr>", desc = "Toggle NeoTree" },
	},
}
