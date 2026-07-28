-- Encoding
vim.g.encoding = "UTF-8"
vim.o.fileencoding = "utf-8"
-- Show line number
vim.opt.number = true
-- Ignore case
vim.opt.ignorecase = true
-- Smart case
vim.opt.smartcase = true
-- Hightlight search
vim.opt.hlsearch = false
-- Wrap
vim.opt.wrap = true
-- Breakindent
vim.opt.breakindent = true
-- Tabstop
vim.opt.tabstop = 4
-- Shiftwidth
vim.opt.shiftwidth = 4
-- Expandtab
vim.opt.expandtab = false
-- CMD Height
vim.o.cmdheight = 1

-- Scrolloff
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8

-- clipboard
vim.o.clipboard = "unnamed"

-- True Color 支持 (解决终端/Tmux 中光标颜色暗淡、无法呈现真彩色的问题)
vim.opt.termguicolors = true

-- Cursor styling (区分 Normal 与 Insert 模式光标)
-- Normal/Visual: 实心大方块 (block-Cursor)
-- Insert: 细竖线 (ver25) + 动态闪烁
-- Replace: 下划线 (hor20)
vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-iCursor-blinkwait700-blinkoff400-blinkon250,r-cr:hor20,o:hor50"

-- Current line highlight (当前行高亮，增强 Normal 模式定位)
vim.opt.cursorline = true

-- 显式定义高对比度光标颜色（确保 Normal 模式方块醒目耀眼）
local set_cursor_hl = function()
	-- Normal 模式：纯黑文字 + 纯白高亮背景方块（醒目清晰）
	vim.api.nvim_set_hl(0, "Cursor", { fg = "#000000", bg = "#ffffff", force = true })
	-- Insert 模式：荧光绿细竖线
	vim.api.nvim_set_hl(0, "iCursor", { fg = "#000000", bg = "#50fa7b", force = true })
end

set_cursor_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = set_cursor_hl,
})

