return {
	{
		"mason-org/mason.nvim",
		version = "*",
		dependencies = {
			"mason-org/mason-lspconfig.nvim",
			"neovim/nvim-lspconfig",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
		},
		config = function()
			require("mason").setup({
				ui = {
					border = "rounded",
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})

			-- 由 lua/lsp/servers/ 与 rustaceanvim 统一管理启用，关闭 automatic_enable 避免重复挂载
			-- 注：基于 Python venv 的 LSP（basedpyright / cmake）由 uv tool 管理，避免系统缺少 python3.12-venv 导致 Mason venv 损坏
			require("mason-lspconfig").setup({
				automatic_enable = false,
				ensure_installed = {
					"lua_ls",
					"ruff",
					"clangd",
					"taplo",
					"yamlls",
					"jsonls",
					"bashls",
					"marksman",
				},
			})

			-- 自动安装调试器与格式化工具（codelldb 供 Rust/C++ DAP；Python 工具 cmake/debugpy/clang-format 由 uv 或系统提供）
			require("mason-tool-installer").setup({
				ensure_installed = {
					"codelldb",
					"stylua",
				},
				auto_update = false,
				run_on_start = true,
			})
		end,
	},

	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			lightbulb = {
				enable = true,
				sign = false,
			},
			symbol_in_winbar = {
				enable = false, -- 由 dropbar.nvim 提供更现代的顶部面包屑导航
			},
		},
	},
}
