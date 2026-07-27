return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				style = "night",
				styles = {
					comments = { italic = true },
					keywords = { italic = true },
				},
			})
		end,
	},
}
