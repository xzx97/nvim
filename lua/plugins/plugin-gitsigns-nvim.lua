return {
	{
		event = "VeryLazy",
		"lewis6991/gitsigns.nvim",
		opts = {
			current_line_blame = false,
			on_attach = function(bufnr)
				local gs = require("gitsigns")
				local function gmap(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
				end

				-- 逐块跳转与审查/回滚 AI 改动
				gmap("n", "]h", function()
					gs.nav_hunk("next")
				end, "Next Git Hunk")
				gmap("n", "[h", function()
					gs.nav_hunk("prev")
				end, "Prev Git Hunk")
				gmap("n", "<leader>gp", gs.preview_hunk, "Git: Preview Hunk")
				gmap("n", "<leader>gs", gs.stage_hunk, "Git: Stage Hunk")
				gmap("n", "<leader>gr", gs.reset_hunk, "Git: Reset Hunk")
				gmap("v", "<leader>gs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Git: Stage Selected Hunk")
				gmap("v", "<leader>gr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Git: Reset Selected Hunk")
				gmap("n", "<leader>gR", gs.reset_buffer, "Git: Reset Buffer")
				gmap("n", "<leader>gb", gs.toggle_current_line_blame, "Git: Toggle Line Blame")
			end,
		},
	},
}
