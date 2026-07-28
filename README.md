# 🚀 Neovim 0.11 高效配置指南 (Ultimate Cheat Sheet)

欢迎使用精心打磨的现代化 Neovim 0.11 配置！本配置结合了 **Neovim 0.11 原生 LSP 特性**、**Rust 驱动的高性能补全 (Blink.cmp)**、**C 语言加速搜索 (Telescope FZF)**、**Conform 自动格式化**、**WhichKey 快捷键提示** 与 **Yazi 终端文件管理器**。

---

## ⌨️ 核心 Leader 键与快捷键提示 (`which-key.nvim`)

本配置的全局 **Leader 键** 设定为 **分号 `;`**。

- **按 `;` 并稍作停顿**：底部会自动弹出半透明提示面板，显示所有可用快捷键。
- **`<leader>?`**：弹窗查看当前 Buffer 的所有局部快捷键。

---

## ⚡ 基础操作与窗口导航

### 1. 快速平移与滚动
- **`<C-u>`**：向上平滑滚动 9 行
- **`<C-d>`**：向下平滑滚动 9 行

### 2. 连续缩进 (Visual 模式)
- **`<`** / **`>`**：在选中代码后按 `<` 或 `>` 进行缩进，缩进后**继续保持选中状态**，方便连续调整。

### 3. 多窗口与 Tmux 无缝平滑跳转 (`Navigator.nvim`)
在 Neovim 分屏或与 Tmux 联动时，直接使用 Vim 原生方向按键无缝切换分屏：
- **`<C-h>`**：跳转到左侧窗口
- **`<C-j>`**：跳转到下方窗口
- **`<C-k>`**：跳转到上方窗口
- **`<C-l>`**：跳转到右侧窗口

### 4. 分屏窗口大小快速调整
- **`s>`**：增加当前窗口宽度 (+20)
- **`s<`**：减少当前窗口宽度 (-20)
- **`sj`**：增加当前窗口高度 (+10)
- **`sk`**：减少当前窗口高度 (-10)
- **`s=`**：恢复所有分屏平分等高等宽

---

## 💡 LSP 智能编程与极致补全 (`saghen/blink.cmp`)

基于 Rust 匹配算法的超高速补全，支持自动行内 **Ghost Text（灰色提示）** 与 **Inlay Hints（行内类型提示）**。

### 1. 补全快捷键
| 快捷键 | 功能说明 |
| :--- | :--- |
| **`<Enter>`** (`<CR>`) | **确认 / 采纳** 当前选中的补全候选项 |
| **`<Tab>`** | **选择下一个** 补全候选项 (Select Next) / 移动 Snippet 占位符 |
| **`<Shift-Tab>`** (`<S-Tab>`) | **选择上一个** 补全候选项 (Select Prev) / 后退 Snippet 占位符 |
| **`<M-i>`** (`Alt + i`) | **手动呼出 / 隐藏** 补全与文档菜单 (避免输入法冲突) |
| **`<C-n>`** / **`<Down>`** | 选择下一个补全候选项 |
| **`<C-p>`** / **`<Up>`** | 选择上一个补全候选项 |
| **`<C-e>`** | 关闭 / 取消补全弹窗 |
| **`<C-f>` / `<C-b>`** | 向下 / 向上滚动文档悬浮窗内容 |

### 2. LSP 导航与重构
| 快捷键 | 功能说明 |
| :--- | :--- |
| **`gd`** / `gri` | 跳转到定义 (Go to Definition) |
| **`gD`** | 跳转到声明 (Go to Declaration) |
| **`gi`** | 跳转到接口实现 (Go to Implementation) |
| **`gr`** / `grr` | 查找所有引用 (Find References) |
| **`K`** | 查看光标处函数/变量的悬浮文档 (Hover) |
| **`<C-k>`** | 查看函数签名提示 (Signature Help) |
| **`<leader>rn`** / `grn` | 重命名变量/函数 (Rename Symbol) |
| **`<leader>ca`** / `gra` | 呼出代码重构建议 (Code Action / 自动修复) |
| **`<leader>f`** | 手动格式化当前文件 (`conform.nvim` 异步格式化) |
| **`<leader>uf`** | 开关保存自动格式化开关 (`:FormatToggle`) |
| **`<leader>uh`** | 开关行内类型提示 (Toggle Inlay Hints) |

> 💡 **安全代码格式化**：为了防止在公共/开源项目中提交无关的代码格式修改，**保存自动格式化（Format-on-Save）默认设为关闭**。保存文件 (`:w`) 不会改动任何格式。如需格式化代码，可手动按 `;f` 格式化，或按 `;uf` (或输入 `:FormatToggle`) 为当前项目临时开启保存自动格式化。

---

## 📂 文件管理与全局搜索

集成 **Telescope (C 语言 FZF 扩展加速)**、**Yazi 终端文件管理器** 与 **NvimTree 侧边栏**：

### 1. 极速模糊搜索 (`Telescope` + `fzf-native`)
- **`<leader>p`**：根据文件名快速搜索项目文件 (Find Files)
- **`<leader>P`**：根据文本内容全文搜索项目 (Live Grep)
- **`<C-q>`**：查看最近打开的历史文件 (Old Files)
- **`<leader>rs`**：恢复上一次搜索窗口与状态 (Resume Search)

### 2. Yazi 悬浮文件管理器 (`yazi.nvim`)
按快捷键调出原汁原味的现代化终端文件管理器 Yazi：
- **`<leader>-`**：在当前编辑文件所在目录打开 Yazi
- **`<leader>cw`**：在项目根目录 (cwd) 打开 Yazi
- **`<C-up>`**：恢复上一次 Yazi 会话窗口

### 3. NvimTree 侧边栏树
- **`<C-m>`**：开启 / 关闭左侧文件树

### 4. Buffer 顶栏标签页导航 (`bufferline.nvim`)
- **`<leader>1` ~ `<leader>9>`**：直接跳转到第 1 ~ 9 个 Buffer 标签页
- **`<leader>]`**：切换到下一个 Buffer
- **`<leader>[`**：切换到上一个 Buffer
- **`<leader>c`**：关闭当前 Buffer 标签页

---

## 🚨 诊断与代码检查 (`Trouble.nvim`)

使用 `Trouble` 以全景可视化列表面板管理项目报错与 Warning：

- **`<leader>xx`**：开启 / 关闭全项目诊断错误列表 (Diagnostics)
- **`<leader>xX`**：开启 / 关闭当前文件诊断错误列表 (Buffer Diagnostics)
- **`<leader>cs`**：开启右侧大纲视图 (Symbols / 大纲树)
- **`<leader>cl`**：开启右侧 LSP 详细定义与引用面板
- **`<leader>e`**：浮窗显示光标处的详细报错信息
- **`[d` / `]d`**：快速在当前文件的报错点之间向前/向后跳转

---

## 🐙 Git 协作与状态栏 (`lualine.nvim` + `gitsigns`)

- **底部状态栏 (`lualine`)**：右下角以 `⚙ basedpyright, ruff` 形式实时显示当前文件挂载的活跃 LSP 服务端，左下角显示 Git 分支与改动行数。
- **`lewis6991/gitsigns.nvim`**：在行号旁实时以彩色符号显示代码的增加（`+`）、修改（`~`）与删除（`-`）。
- **`tpope/vim-fugitive`**：运行 `:Git` / `:Gdiffsplit` 执行全功能 Git 操作与 Commit/Diff。
- **`rhysd/conflict-marker.vim`**：合并分支发生冲突时，自动高亮 Git 冲突标记并协助跳转与解决。

---

## 🛠️ 语言服务器与工具管理 (`Mason`)

在 Neovim 中输入命令：
```vim
:Mason
```
即可开启图形化面板，一键搜索、安装与更新各种语言的 LSP 服务端（如 `basedpyright`, `ruff`, `lua_ls`, `clangd` 等）与代码格式化工具。

---

> 💡 **小提示**：如果日常遇到插件升级或 LSP 安装，直接在 Neovim 中输入 `:Lazy` 或 `:Mason` 即可可视化管理。祝编码愉快！
