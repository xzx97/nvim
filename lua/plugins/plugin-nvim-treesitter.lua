return {
	{
		event = "VeryLazy",
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		build = ":TSUpdate",
		config = function()
			local ok, configs = pcall(require, "nvim-treesitter.configs")
			if not ok then
				return
			end

			configs.setup({
				ensure_installed = {
					"c",
					"cpp",
					"cmake",
					"rust",
					"toml",
					"lua",
					"vim",
					"vimdoc",
					"python",
					"yaml",
					"json",
					"bash",
					"dockerfile",
					"proto",
					"diff",
					"gitcommit",
					"markdown",
					"markdown_inline",
				},
				sync_install = false,
				highlight = { enable = true },
				indent = { enable = true },
			})
		end,
	},
}
