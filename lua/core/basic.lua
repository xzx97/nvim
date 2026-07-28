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

-- Cursor styling (区分 Normal 与 Insert 模式光标形态)
-- Normal/Visual: 实心方块 (block)
-- Insert: 细竖线 (ver25) + 动态闪烁
-- Replace: 下划线 (hor20)
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25-blinkwait700-blinkoff400-blinkon250,r-cr:hor20,o:hor50"

-- Current line highlight (当前行高亮，增强 Normal 模式定位)
vim.opt.cursorline = true


