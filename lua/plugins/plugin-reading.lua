return {
	-- 2025-2026 现代核心工具箱：大日志不卡顿 + 高性能缩进作用域线 + 同屏符号引用高亮跳转
	{
		"folke/snacks.nvim",
		priority = 900,
		lazy = false,
		opts = {
			bigfile = { enabled = true },
			quickfile = { enabled = true },
			indent = {
				enabled = true,
				animate = { enabled = false },
			},
			words = { enabled = true },
			notifier = { enabled = true, timeout = 3000 },
		},
		keys = {
			{
				"]]",
				function()
					Snacks.words.jump(vim.v.count1)
				end,
				desc = "Next Reference (Snacks)",
			},
			{
				"[[",
				function()
					Snacks.words.jump(-vim.v.count1)
				end,
				desc = "Prev Reference (Snacks)",
			},
		},
	},

	-- 读长函数/长文件时，顶部吸顶固定当前 class / impl / fn / if 上下文
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = "VeryLazy",
		opts = {
			enable = true,
			max_lines = 4,
			multiline_threshold = 2,
			trim_scope = "outer",
		},
		keys = {
			{ "<leader>uc", "<cmd>TSContext toggle<cr>", desc = "Toggle Treesitter Context" },
		},
	},

	-- 顶部交互式面包屑导航栏（模块 > 类 > 函数，类似 IDE）
	{
		"Bekaboo/dropbar.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>cb",
				function()
					require("dropbar.api").pick()
				end,
				desc = "Pick Breadcrumb Symbol (Dropbar)",
			},
		},
	},

	-- 内联浮窗预览定义/引用/实现（零跳离当前文件，保持代码阅读心流）
	{
		"DNLHC/glance.nvim",
		cmd = "Glance",
		opts = {
			border = {
				enable = true,
				top_char = "─",
				bottom_char = "─",
			},
		},
		keys = {
			{ "gpd", "<cmd>Glance definitions<cr>", desc = "Peek Definitions (Glance)" },
			{ "gpr", "<cmd>Glance references<cr>", desc = "Peek References (Glance)" },
			{ "gpi", "<cmd>Glance implementations<cr>", desc = "Peek Implementations (Glance)" },
			{ "gpt", "<cmd>Glance type_definitions<cr>", desc = "Peek Type Definitions (Glance)" },
		},
	},

	-- 极速跨屏跳转（绑定在 gs / gS，避免与 core/keybindings.lua 的 s>/sj/sk 窗口缩放冲突）
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"gs",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash Jump",
			},
			{
				"gS",
				mode = { "n", "x", "o" },
				function()
					require("flash").treesitter()
				end,
				desc = "Flash Treesitter Select",
			},
		},
	},
}
