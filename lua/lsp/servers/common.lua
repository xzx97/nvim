-- 工程常用配置/脚本/构建文件 LSP（Neovim 0.12 原生 vim.lsp.config / vim.lsp.enable）
-- 注意：Rust (rust-analyzer) 由 mrcjkb/rustaceanvim 自动接管，不在此处重复启用

vim.lsp.config("yamlls", {
	settings = {
		yaml = {
			keyOrdering = false,
			schemaStore = { enable = true },
		},
	},
})

for _, server in ipairs({
	"taplo",
	"yamlls",
	"jsonls",
	"bashls",
	"cmake",
	"marksman",
}) do
	vim.lsp.enable(server)
end
