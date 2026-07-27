return {
	{
		"williamboman/mason.nvim",
		version = "*",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"neovim/nvim-lspconfig"
		},
		config = function()
			require("mason").setup {
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			}
			require("mason-lspconfig").setup {
				ensure_installed = {
					"lua_ls",
					"basedpyright",
					"ruff",
				}
			}
		end
	},

	{
		"glepnir/lspsaga.nvim", -- LSP UI 增强
		config = function()
			require("lspsaga").setup({
				lightbulb = {
					enable = true,
					sign   = false
				}
			})
		end,
	},
}
