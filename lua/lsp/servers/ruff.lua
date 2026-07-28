local lspconfig = require('lspconfig')

lspconfig.ruff.setup({
	on_attach = function(client)
		-- 让 Ruff 只专注 Linting 和格式化，禁止输出行内类型提示，避免与 Basedpyright 重复
		client.server_capabilities.inlayHintProvider = false
	end,
	init_options = {
		settings = {
			logLevel = 'debug',
		}
	}
})
