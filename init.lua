-- ~/.config/nvim/init.lua

-- 1. 设置核心配置与按键映射 (先于 lazy.nvim 以保证 mapleader 生效)
require("core")

-- 2. 引导与初始化 lazy.nvim 插件管理器
require("utils")

-- 3. 加载 LSP 与诊断配置
require("lsp")

-- 4. 加载全局主题联动 (theme-switch)，若未生成则回退到 tokyonight-night
local ok_unified = pcall(require, "active_theme")
if not ok_unified then
	pcall(vim.cmd.colorscheme, "tokyonight-night")
end
