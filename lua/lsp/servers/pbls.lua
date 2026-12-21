vim.lsp.config("pbls", {
	cmd = { "pbls" },
	filetypes = { "proto" },
	root_markers = { "buf.yaml", "BUILD.bazel", ".git" },
})
vim.lsp.enable("pbls")
