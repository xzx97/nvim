vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			disableOrganizeImports = true,
			analysis = {
				ignore = { "*" },
				inlayHints = {
					variableTypes = true,
					functionReturnTypes = true,
					callArgumentNames = "off",
					genericTypes = false,
				},
			},
		},
	},
})
vim.lsp.enable("basedpyright")
