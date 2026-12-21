-- Antigravity / AI Agent Friendly Core Helpers:
-- 1. Zero-friction auto-reload when Antigravity edits files on disk
-- 2. One-key copy of @path:line / code snippet / LSP diagnostics straight to clipboard for Antigravity chat

-- Bulletproof autoread for external agent edits
vim.opt.autoread = true
vim.opt.updatetime = 250

local agy_group = vim.api.nvim_create_augroup("AntigravityAutoReload", { clear = true })

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI", "TermClose", "TermLeave" }, {
	group = agy_group,
	callback = function()
		if vim.o.buftype ~= "nofile" and vim.fn.mode() ~= "c" then
			vim.cmd("silent! checktime")
		end
	end,
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
	group = agy_group,
	callback = function()
		vim.notify("文件已被外部工具（如 Antigravity）更新，缓冲区已自动重载", vim.log.levels.INFO, {
			title = "AutoReload",
		})
	end,
})

local function rel_path()
	local path = vim.fn.expand("%:.")
	if path == "" then
		path = vim.fn.expand("%:p")
	end
	return path
end

-- <leader>ay (Normal): 复制 @相对路径:当前行号 给 Antigravity
vim.keymap.set("n", "<leader>ay", function()
	local ref = string.format("@%s:%d", rel_path(), vim.fn.line("."))
	vim.fn.setreg("+", ref)
	vim.notify("已复制位置给 Antigravity: " .. ref, vim.log.levels.INFO)
end, { silent = true, desc = "Copy @file:line for Antigravity" })

-- <leader>ay (Visual): 复制 @相对路径:起止行号 + 选中代码块 给 Antigravity
vim.keymap.set("v", "<leader>ay", function()
	local l1 = vim.fn.line("v")
	local l2 = vim.fn.line(".")
	if l1 > l2 then
		l1, l2 = l2, l1
	end
	local path = rel_path()
	local ft = vim.bo.filetype or ""
	local lines = vim.api.nvim_buf_get_lines(0, l1 - 1, l2, false)
	local payload = string.format("@%s:%d-%d\n```%s\n%s\n```", path, l1, l2, ft, table.concat(lines, "\n"))
	vim.fn.setreg("+", payload)
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
	vim.notify(string.format("已复制代码片段给 Antigravity: @%s:%d-%d", path, l1, l2), vim.log.levels.INFO)
end, { silent = true, desc = "Copy @file:range + snippet for Antigravity" })

-- <leader>ad: 复制当前文件全部 LSP 诊断报错（含行号）直接贴给 Antigravity 修复
vim.keymap.set("n", "<leader>ad", function()
	local diags = vim.diagnostic.get(0)
	if #diags == 0 then
		vim.notify("当前文件没有 LSP 诊断问题", vim.log.levels.INFO)
		return
	end
	local sev_names = {
		[vim.diagnostic.severity.ERROR] = "ERROR",
		[vim.diagnostic.severity.WARN] = "WARN",
		[vim.diagnostic.severity.INFO] = "INFO",
		[vim.diagnostic.severity.HINT] = "HINT",
	}
	local path = rel_path()
	local out = { string.format("Diagnostics in @%s:", path) }
	for _, d in ipairs(diags) do
		local sev = sev_names[d.severity] or "DIAG"
		local msg = (d.message or ""):gsub("\n", " ")
		table.insert(out, string.format("- [%s] %s:%d:%d: %s", sev, path, d.lnum + 1, d.col + 1, msg))
	end
	vim.fn.setreg("+", table.concat(out, "\n"))
	vim.notify(string.format("已复制 %d 条诊断信息给 Antigravity", #diags), vim.log.levels.INFO)
end, { silent = true, desc = "Copy buffer diagnostics for Antigravity" })

-- <leader>ar: 手动立即检查并重载全部缓冲区
vim.keymap.set("n", "<leader>ar", "<cmd>checktime<cr>", { silent = true, desc = "Reload externally modified files" })
