return {
	-- 多文件 Git Diff 审查神器（审查 Antigravity / AI Agent 多文件改动首选）
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles" },
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			enhanced_diff_hl = true,
			view = {
				default = {
					layout = "diff2_horizontal",
				},
				merge_tool = {
					layout = "diff3_mixed",
				},
			},
		},
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diffview: Review Working Tree" },
			{ "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Diffview: Close" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview: Current File History" },
			{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview: Repo History" },
		},
	},

	-- 跨项目可视化搜改（基于 ripgrep，核查 AI 重构/改名漏网之鱼）
	{
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		opts = {},
		keys = {
			{ "<leader>sr", "<cmd>GrugFar<cr>", desc = "Search & Replace (GrugFar)" },
			{
				"<leader>sw",
				function()
					require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })
				end,
				desc = "Search Current Word (GrugFar)",
			},
		},
	},
}
