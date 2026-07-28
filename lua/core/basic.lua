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

-- Cursor styling (区分 Normal 与 Insert 模式光标)
-- Normal/Visual: 实心方块 (block)
-- Insert: 细竖线 (ver25) + 闪烁
-- Replace: 下划线 (hor20)
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25-blinkwait700-blinkoff400-blinkon250,r-cr:hor20,o:hor50"

-- Current line highlight (当前行高亮，增强 Normal 模式定位)
vim.opt.cursorline = true

