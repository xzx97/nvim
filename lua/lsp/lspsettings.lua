-- Neovim 0.11 现代化 Diagnostic 配置与图标
vim.diagnostic.config({
	virtual_text = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "✘",
			[vim.diagnostic.severity.WARN]  = "▲",
			[vim.diagnostic.severity.HINT]  = "⚑",
			[vim.diagnostic.severity.INFO]  = "»",
		},
	},
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "always",
	},
})

-- 全局诊断快捷键
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { silent = true, desc = "Open Diagnostic Float" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { silent = true, desc = "Previous Diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { silent = true, desc = "Next Diagnostic" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { silent = true, desc = "Diagnostic Quickfix List" })

-- 切换 Inlay Hints 行内类型提示开关
vim.keymap.set("n", "<leader>uh", function()
	local bufnr = vim.api.nvim_get_current_buf()
	local current_state = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
	local target_state = not current_state
	vim.lsp.inlay_hint.enable(target_state, { bufnr = bufnr })
	if target_state then
		vim.notify("Inlay Hints ENABLED (行内提示已开启)", vim.log.levels.INFO)
	else
		vim.notify("Inlay Hints DISABLED (行内提示已关闭)", vim.log.levels.WARN)
	end
end, { silent = true, desc = "Toggle Inlay Hints" })

-- LspAttach 自动命令：在 LSP 成功附加到 Buffer 时生效
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		
		-- 1. Neovim 0.11 原生开启 Inlay Hints (行内类型与参数提示)
		if client and client:supports_method("textDocument/inlayHint", ev.buf) then
			vim.lsp.inlay_hint.enable(true, { buf = ev.buf })
		end

		-- 2. 设置补全触发 (OmniFunc)
		vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

		-- 3. Buffer 级别的 LSP 快捷键绑定
		local opts = { buffer = ev.buf, silent = true }
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
		vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
		vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts)
		vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts)
		vim.keymap.set("n", "<leader>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, opts)
		vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, opts)
	end,
})

