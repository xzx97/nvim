return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "classic",
			spec = {
				{ "<leader>a", group = "Antigravity / AI Context" },
				{ "<leader>c", group = "Code / LSP / Rust / C++" },
				{ "<leader>d", group = "Debug (DAP)" },
				{ "<leader>g", group = "Git / Diffview / Review" },
				{ "<leader>r", group = "Rename / Resume" },
				{ "<leader>s", group = "Search & Replace" },
				{ "<leader>t", group = "Test (Neotest)" },
				{ "<leader>u", group = "UI / Toggles" },
				{ "<leader>w", group = "Workspace" },
				{ "<leader>x", group = "Diagnostics (Trouble)" },
				{ "gp", group = "Peek (Glance)" },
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
