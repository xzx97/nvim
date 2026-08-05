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
local has_gui_display = (vim.env.DISPLAY and vim.env.DISPLAY ~= "") or (vim.env.WAYLAND_DISPLAY and vim.env.WAYLAND_DISPLAY ~= "")
if not has_gui_display then
  local function osc52_copy(lines)
    local text = table.concat(lines, "\n")
    local b64 = vim.base64.encode(text)
    local osc_seq = string.format("\27]52;c;%s\27\\", b64)
    local passthrough_seq = string.format("\27Ptmux;\27%s\27\\", osc_seq)

    local ok, tty = pcall(io.open, "/dev/tty", "w")
    if ok and tty then
      tty:write(osc_seq)
      tty:write(passthrough_seq)
      tty:flush()
      tty:close()
    else
      io.stdout:write(osc_seq)
      io.stdout:write(passthrough_seq)
      io.stdout:flush()
    end
  end

  vim.g.clipboard = {
    name = "OSC 52 (TTY & Passthrough)",
    copy = {
      ["+"] = osc52_copy,
      ["*"] = osc52_copy,
    },
    paste = {
      ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
      ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
    },
  }
end
vim.opt.clipboard = "unnamedplus"





-- True Color 支持 (解决终端/Tmux 中光标颜色暗淡、无法呈现真彩色的问题)
vim.opt.termguicolors = true

-- Cursor styling (区分 Normal 与 Insert 模式光标形态)
-- Normal/Visual: 实心方块 (block-Cursor)
-- Insert: 细竖线 (ver25) + 动态闪烁 (iCursor)
-- Replace: 下划线 (hor20)
vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-iCursor-blinkwait700-blinkoff400-blinkon250,r-cr:hor20,o:hor50"

-- Current line highlight (当前行高亮，增强 Normal 模式定位)
vim.opt.cursorline = true

-- Mosh & SSH 双重兼容的关怀柔和高亮光标
-- Mosh 依赖显式的 fg 和 bg 属性来将字符单元格渲染为实心高亮方块
local set_cursor_hl = function()
	-- Normal 模式：柔和淡雅的莫兰迪冰蓝方块 (#89b4fa) + 暗色文字 (#181825)，清晰不刺眼
	vim.api.nvim_set_hl(0, "Cursor", { fg = "#181825", bg = "#89b4fa", force = true })
	-- Insert 模式：柔和薄荷绿 (#a6e3a1)
	vim.api.nvim_set_hl(0, "iCursor", { fg = "#181825", bg = "#a6e3a1", force = true })
end

set_cursor_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = set_cursor_hl,
})


