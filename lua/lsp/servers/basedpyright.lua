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
					variableTypes = false,       -- 禁用臃肿/重复的局部变量类型推导
					functionReturnTypes = true,  -- 保留函数返回类型提示
					callArgumentNames = "off",   -- 禁用冗余参数名提示
					genericTypes = false,
				},
			},
		},
	},
})
