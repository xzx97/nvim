# 🚀 Neovim 0.12 现代化配置指南（AI Agent / Antigravity 时代版）

面向 **Neovim 0.12 + AI Agent 协作（Antigravity 友好）** 打造的极速代码阅读、Diff 审查、交互式调试与多语言 LSP 工作台。

- **全局 Leader 键**：分号 **`;`**（按 `;` 停顿即可弹出 `which-key` 分组菜单，`<leader>?` 查看当前 Buffer 快捷键）
- **核心设计理念**：外部 Agent 负责大块生成，Neovim 专注 **自动热重载 + 一键喂上下文 + 极速阅读 + 多文件 Diff 审查 + 断点调试与单测验证**。

---

## 🤖 Antigravity / AI Agent 友好工作流 (`lua/core/antigravity.lua`)

- **全自动零干扰重载（`autoread`）**：当 Antigravity 在磁盘上修改文件时，Neovim 在切回焦点、进入 Buffer 或光标停顿时自动静默 `checktime` 刷新，不再弹出 `W11` 冲突警告。
- **`<leader>ay`（Normal 模式）**：复制当前 `@相对路径:行号` 到系统剪贴板，直接粘贴给 Antigravity 定位代码。
- **`<leader>ay`（Visual 模式）**：复制 `@相对路径:起止行号` + 选中代码块（带语言围栏）给 Antigravity。
- **`<leader>ad`**：一键汇总当前文件的全部 LSP 诊断报错（含精确 `file:line:col`）并复制到剪贴板，直接丢给 Antigravity 修复。
- **`<leader>ar`**：手动立即触发全缓冲区外部改动检查。

---

## 🔍 多文件审查与全局搜改 (`diffview.nvim` + `gitsigns` + `grug-far`)

| 快捷键 | 功能说明 |
| :--- | :--- |
| **`<leader>gd`** | 打开 **Diffview** 全景审查工作区改动（左侧改动文件树 + 右侧双栏高亮 Diff） |
| **`<leader>gD`** | 关闭 Diffview |
| **`<leader>gh` / `<leader>gH`** | 查看当前文件 / 全仓库 Git 历史 |
| **`]h` / `[h`** | 在当前文件的 Git 改动块之间前后跳转 |
| **`<leader>gp`** | 浮窗预览当前改动块 Diff |
| **`<leader>gs` / `<leader>gr`** | 暂存 / 一键回滚当前改动块（支持 Visual 局部回滚） |
| **`<leader>gb`** | 开关当前行 Git Blame |
| **`<leader>sr` / `<leader>sw`** | 打开 **GrugFar** 跨项目可视化搜索与替换（核查重构/改名神器） |

---

## 📖 极速代码阅读与导航 (`snacks` + `glance` + `flash` + `dropbar` + `treesitter-context`)

| 快捷键 | 功能说明 |
| :--- | :--- |
| **`gpd` / `gpr` / `gpi` / `gpt`** | **Glance 内联预览** 定义 / 引用 / 实现 / 类型定义（不跳离当前文件，按 `Esc` 归位） |
| **`gs` / `gS`** | **Flash** 跨屏双字符极速跳转 / Treesitter 语法块选中 |
| **`]]` / `[[`** | **Snacks Words** 在同文件变量引用之间快速跳转 |
| **`<leader>cb`** | **Dropbar** 交互式顶部面包屑符号跳转 |
| **`<leader>uc`** | 开关 **Treesitter Context**（读长函数时顶部吸顶锁定当前 `fn/impl/class` 头部） |
| **`<leader>p` / `<leader>P`** | Telescope 文件模糊搜索 / 全文 Live Grep（`<C-q>` 历史文件，`<leader>rs` 恢复搜索） |
| **`<leader>-` / `<leader>cw`** | Yazi 悬浮终端文件管理器（当前文件目录 / 项目根目录） |
| **`<C-m>`** | NvimTree 左侧文件树 |

---

## 💡 现代 LSP（Neovim 0.12 原生 `vim.lsp.config`）与语言增强

已基于 Neovim 0.12 原生 `vim.lsp.config` / `vim.lsp.enable` 重构（移除已废弃的 `lspconfig.setup` 与空 `none-ls`），由 **`mason-org/mason.nvim`** + **`mason-tool-installer`** 自动维护以下语言栈：
- **Rust**：`mrcjkb/rustaceanvim`（自动接管 `rust-analyzer`，支持 clippy、宏展开 `<leader>ce`、错因解释 `<leader>cx`、单测 `<leader>cR`、调试 `<leader>cD`、打开 Cargo `<leader>cC`）+ `saecki/crates.nvim`
- **C / C++ / CUDA / ROS2**：`clangd` + `clangd_extensions.nvim`（`<leader>ch` 切换头文件/源文件）+ `cmake` + `pbls` (Protobuf)
- **Python**：`basedpyright` + `ruff`
- **工程配置**：`lua_ls`、`taplo` (TOML)、`yamlls`、`jsonls`、`bashls`、`marksman`
- **诊断与补全**：`saghen/blink.cmp`（Rust 模糊匹配）+ `tiny-inline-diagnostic.nvim`（多行清晰报错）+ 原生 `inlay_hint`（`<leader>uh` 开关）

### 常用 LSP 与格式化键位
- **`gd` / `gD` / `gi` / `gr` / `<leader>D`**：定义 / 声明 / 实现 / 引用 / 类型定义
- **`K` / `gK`**：悬浮文档 / 函数签名提示（`<C-k>` 完整保留给 `Navigator.nvim` 切窗）
- **`<leader>rn` / `<leader>ca`**：重命名 / Code Action
- **`<leader>f` / `<leader>uf`**：`conform.nvim` 手动格式化 / 开关保存自动格式化（默认关闭防污染他人仓库）
- **`<leader>xx` / `<leader>xX` / `<leader>cs` / `[d` / `]d`**：Trouble 全局/单文件诊断、大纲与报错跳转

---

## 🐞 交互式断点调试与单测闭环 (`nvim-dap` + `nvim-dap-view` + `neotest`)

默认自动对接 Mason 安装的 **`codelldb`**（Rust / C / C++）与 **`debugpy`**（Python），调试时自动呼出极简单面板 `dap-view`：

| 快捷键 | 功能说明 |
| :--- | :--- |
| **`<leader>db` / `<leader>dB`** | 切换断点 / 条件断点 |
| **`<leader>dc` / `<leader>dt`** | 启动或继续调试 / 结束调试 |
| **`<leader>dn` / `<leader>di` / `<leader>do`** | Step Over / Step Into / Step Out |
| **`<leader>du` / `<leader>dw`** | 开关 `dap-view` 面板 / 添加变量 Watch |
| **`<leader>tt` / `<leader>tf`** | **Neotest** 运行光标下最近单测 / 当前文件全部单测 |
| **`<leader>td`** | 直接以 **DAP 断点模式** 调试光标下最近单测 |
| **`<leader>ts` / `<leader>to`** | 开关单测树状总览 / 输出面板 |

---

## ⚡ 窗口与基础键位

- **`<C-h/j/k/l>`**：`Navigator.nvim` 在 Neovim 分屏与 Tmux / Zellij 之间无缝跳转
- **`s>` / `s<` / `sj` / `sk` / `s=`**：调整分屏宽高 / 恢复等分
- **`<leader>1..9` / `<leader>[` / `<leader>]` / `<leader>c`**：Buffer 标签页跳转与关闭
- **`<C-u>` / `<C-d>`**：平滑上下滚动 9 行；Visual 模式 `<` / `>` 连续缩进
- **主题联动**：[`init.lua`](init.lua) 自动加载全局 `theme-switch` 生成的 `lua/active_theme.lua`（已在 `.gitignore` 中忽略），无外部主题时自动回退至 `tokyonight-night`。
