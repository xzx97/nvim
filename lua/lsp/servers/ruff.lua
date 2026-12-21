vim.lsp.config("ruff", {
	on_attach = function(client)
		-- 让 Ruff 只专注 Linting 与格式化，避免与 Basedpyright 行内提示重复
		client.server_capabilities.inlayHintProvider = false
	end,
	init_options = {
		settings = {
			logLevel = "warn",
		},
	},
})
vim.lsp.enable("ruff")
