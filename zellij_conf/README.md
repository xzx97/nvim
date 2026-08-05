# 🚀 Zellij 配置文件说明 (Tmux 习惯无缝迁移)

本文件夹包含了从原 `.tmux.conf` 配置迁移至 **Zellij** 的完整配置文件及使用说明。

---

## 📌 关联与生效方式

配置文件位于当前目录 `zellij_conf/config.kdl`。已通过软链接挂载至默认的 Zellij 配置路径：

```bash
# 自动软链接关系：
~/.config/zellij/config.kdl -> /home/xzx/.config/nvim/zellij_conf/config.kdl
```

如需在其他新机器上手动关联，只需运行以下命令：
```bash
mkdir -p ~/.config/zellij
ln -sf /path/to/nvim/zellij_conf/config.kdl ~/.config/zellij/config.kdl
```

---

## ⌨️ 快捷键映射一览表 (Cheatsheet)

### 1. 经典 Tmux 前缀模式 (`Ctrl + b`)

按下 `Ctrl + b` 进入 **Tmux 模式**，随后按以下按键执行对应操作：

| 快捷键 | 功能说明 | 对应 Tmux 习惯 |
| :--- | :--- | :--- |
| `"` / `-` / `s` | 下方新建分屏 (Split Horizontal) | `bind "s"` / `"` |
| `%` / `\|` / `v` | 右侧新建分屏 (Split Vertical) | `bind "v"` / `%` |
| `z` | 最大化 / 还原当前分屏 | `bind-key z` (Zoom) |
| `c` | 新建标签页 (Tab) | `bind-key c` |
| `,` | 重命名当前标签页 | `bind-key ,` |
| `p` / `n` | 切换至 上一个 / 下一个 标签页 | `bind-key p` / `n` |
| `1` ~ `9` | 快速跳转至第 1 ~ 9 个标签页 | `bind-key 1..9` |
| `x` | 关闭当前分屏 (Close Pane) | `bind-key x` |
| `d` | 脱离 (Detach) 当前会话 | `bind-key d` |
| `[` | 进入滚动/复制模式 (Scroll Mode) | `bind-key [` |

---

### 2. 直连分屏跳转 (继承 `vim-tmux-navigator`)

无需按 `Ctrl + b` 前缀，直接使用组合键即可跨分屏/跨 Vim 无缝跳转：

* `Ctrl + h`：焦点向左移动
* `Ctrl + j`：焦点向下移动
* `Ctrl + k`：焦点向上移动
* `Ctrl + l`：焦点向右移动

---

### 3. 📝 原生 Vim 滚动与搜索模式 (无需打开外部 Editor)

在 Zellij 中按 **`Ctrl + b [`** 进入滚动模式，可以直接使用以下全套 Vim 习惯按键进行滚动和文本搜索：

#### Vim 导航按键 (在 Scroll / Search 模式中)
* **`/`**：进入搜索框，像 Vim 一样搜索文本（输入完回车后生效）。
* **`n`**：查找下一个匹配项 (Search Down)。
* **`N`** / **`p`**：查找上一个匹配项 (Search Up)。
* **`j` / `k`**：向下 / 向上滚动单行。
* **`u` / `d`**：向上 / 向下半页滚动 (Half Page Scroll)。
* **`Ctrl + b` / `Ctrl + f`**：向上 / 向下一整页滚动。
* **`g`**：快速跳转至最顶端 (Scroll to Top)。
* **`G`**：快速跳转至最底端 (Scroll to Bottom)。
* **`y`**：将当前选中的文本复制到系统剪贴板并切回 Normal 模式。
* **`Esc` / `q`**：退出滚动模式。

---

### 💡 关于键盘选择选区（Tmux copy-mode vs Zellij 设计理念）

**说明**：
* **Tmux** 在内部自建了一套完整的光标移动选区机制（如 `v` 选文字、`y` 复制）。
* **Zellij** 官方设计理念认为在终端复用器内部再造一套文本编辑器光标引擎是冗余的，因此在 Zellij 内置的 Scroll 模式中：
  1. **定位与搜索**：直接用 `/` 搜索，或用 `j/k/u/d/g/G` 滚到目标位置。
  2. **选区与复制**：直接用**鼠标拉选**目标文本（已配置 `copy_on_select true`，选中即可自动复制到剪贴板，或按 `y` 复制）。
  3. **纯键盘选区**：如果**必须 100% 用键盘逐字/逐行选区**，直接按 **`e`** 键，系统会立刻以只读方式用 `nvim` 打开当前屏幕缓冲区，在此可用 `v` / `V` / `Ctrl+v` 随意选中并 `y` 复制，完事 `:q!` 退出。
