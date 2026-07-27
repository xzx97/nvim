return {
	{
		event = "VeryLazy",
		"nvimtools/none-ls.nvim",
		config = function()
			local null_ls = require("null-ls")

			null_ls.setup({
				sources = {
					-- Ruff 已由 lspconfig.ruff (LSP 原生服务端) 提供格式化与诊断，
					-- 无需在 none-ls / null-ls 中重复配置。
				},
			})
		end,
	},
}
