local lspconfig = require('lspconfig')

lspconfig.basedpyright.setup({
	settings = {
		basedpyright = {
			-- Using Ruff's import organizer
			disableOrganizeImports = true,
			analysis = {
				-- Ignore all files for analysis to exclusively use Ruff for linting
				ignore = { '*' },
				inlayHints = {
					variableTypes = true,        -- 保留变量类型提示（已通过 ruff.lua 去重，单份正常显示）
					functionReturnTypes = true,  -- 保留函数返回类型提示
					callArgumentNames = "off",   -- 禁用参数名提示（减少冗余）
					genericTypes = false,
				},
			},
		},
	},
})
