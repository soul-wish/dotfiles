return { -- Useful plugin to show you pending keybinds.
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		spec = {
			{ "<leader>s", group = "[S]earch" },
			{ "<leader>g", group = "[G]it" },
			{ "<leader>w", group = "[W]indow" },
			{ "<leader>b", group = "[B]uffer" },
			{ "<leader>q", group = "[Q]uit" },
			{ "<leader>t", group = "[T]oggle" },
		},
	},
}
