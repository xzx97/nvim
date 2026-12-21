-- Neovim 0.12 现代化 Diagnostic 与 LSP 配置
vim.diagnostic.config({
	-- 由 tiny-inline-diagnostic.nvim 渲染可读性更高的多行内联诊断，避免重复显示
	virtual_text = false,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "✘",
			[vim.diagnostic.severity.WARN] = "▲",
			[vim.diagnostic.severity.HINT] = "⚑",
			[vim.diagnostic.severity.INFO] = "»",
		},
	},
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "always",
	},
})

-- 为所有原生 vim.lsp.config 服务器注入 blink.cmp 补全能力
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink then
	vim.lsp.config("*", {
		capabilities = blink.get_lsp_capabilities(),
	})
end

-- 全局诊断快捷键（Neovim 0.11/0.12 原生 vim.diagnostic.jump）
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { silent = true, desc = "Open Diagnostic Float" })
vim.keymap.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { silent = true, desc = "Previous Diagnostic" })
vim.keymap.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { silent = true, desc = "Next Diagnostic" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { silent = true, desc = "Diagnostic Quickfix List" })

-- 切换 Inlay Hints 行内类型提示开关
vim.keymap.set("n", "<leader>uh", function()
	local bufnr = vim.api.nvim_get_current_buf()
	local target_state = not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
	vim.lsp.inlay_hint.enable(target_state, { bufnr = bufnr })
	if target_state then
		vim.notify("Inlay Hints ENABLED (行内类型提示已开启)", vim.log.levels.INFO)
	else
		vim.notify("Inlay Hints DISABLED (行内类型提示已关闭)", vim.log.levels.WARN)
	end
end, { silent = true, desc = "Toggle Inlay Hints" })

-- LspAttach 自动命令：在 LSP 成功附加到 Buffer 时生效
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)

		-- 1. 原生开启 Inlay Hints (读 Rust / C++ / Python 代码极佳)
		if client and client:supports_method("textDocument/inlayHint", ev.buf) then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end

		-- 2. 设置 OmniFunc
		vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

		-- 3. Buffer 级别 LSP 快捷键（不占用 <C-k> 保留给 Navigator.nvim，不覆盖 conform.nvim 的 <leader>f）
		local function bmap(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
		end
		bmap("n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
		bmap("n", "gd", vim.lsp.buf.definition, "Goto Definition")
		bmap("n", "K", vim.lsp.buf.hover, "Hover Documentation")
		bmap("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
		bmap("n", "gi", vim.lsp.buf.implementation, "Goto Implementation")
		bmap("n", "gr", vim.lsp.buf.references, "Goto References")
		bmap("n", "<leader>D", vim.lsp.buf.type_definition, "Type Definition")
		bmap("n", "<leader>rn", vim.lsp.buf.rename, "LSP Rename")
		bmap({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "LSP Code Action")
		bmap("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add Workspace Folder")
		bmap("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove Workspace Folder")
		bmap("n", "<leader>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, "List Workspace Folders")
	end,
})
