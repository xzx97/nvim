return {
	-- 多行可读内联诊断（读 Rust 借用检查 / C++ 模板 / AI 改动报错极度清晰）
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "LspAttach",
		priority = 1000,
		opts = {
			preset = "modern",
			options = {
				show_source = { enabled = true },
				multilines = { enabled = true, always_show = true },
				show_all_diags_on_cursorline = true,
			},
		},
	},
}
