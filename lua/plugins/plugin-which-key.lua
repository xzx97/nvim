return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "classic",
			spec = {
				{ "<leader>c", group = "Code / LSP / Symbols" },
				{ "<leader>x", group = "Diagnostics / Trouble" },
				{ "<leader>w", group = "Workspace" },
				{ "<leader>r", group = "Rename / Resume" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
}
