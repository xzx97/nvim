return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		init = function()
			-- 默认禁用保存自动格式化，防止污染公共/开源项目的 Git Commit 历史
			vim.g.disable_autoformat = true

			-- 创建 FormatToggle 命令，方便在个人项目中一键开启/关闭自动格式化
			vim.api.nvim_create_user_command("FormatToggle", function()
				if vim.g.disable_autoformat then
					vim.g.disable_autoformat = false
					vim.notify("Auto-format-on-save ENABLED (保存自动格式化已开启)", vim.log.levels.INFO)
				else
					vim.g.disable_autoformat = true
					vim.notify("Auto-format-on-save DISABLED (保存自动格式化已关闭)", vim.log.levels.WARN)
				end
			end, { desc = "Toggle autoformat on save" })
		end,
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "Format buffer (manual)",
			},
			{
				"<leader>uf",
				"<cmd>FormatToggle<cr>",
				desc = "Toggle Auto-Format on Save",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_format", "isort" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				rust = { "rustfmt" },
				toml = { "taplo" },
			},
			format_on_save = function(bufnr)
				-- 如果全局或当前 Buffer 禁用了自动格式化，则不执行
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return { timeout_ms = 500, lsp_format = "fallback" }
			end,
		},
	},
}
