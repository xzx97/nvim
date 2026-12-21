return {
	-- Rust 终极开发插件：自动接管本地 rust-analyzer、宏展开、单测与 codelldb 断点调试
	{
		"mrcjkb/rustaceanvim",
		version = "^9",
		lazy = false, -- 官方要求不懒加载（内部已按 ft = rust 延迟）
		init = function()
			vim.g.rustaceanvim = {
				tools = {
					hover_actions = {
						replace_builtin_hover = false,
					},
				},
				server = {
					on_attach = function(_, bufnr)
						local function rmap(lhs, rhs, desc)
							vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
						end
						rmap("<leader>ce", "<cmd>RustLsp expandMacro<cr>", "Rust: Expand Macro")
						rmap("<leader>cx", "<cmd>RustLsp explainError<cr>", "Rust: Explain Error")
						rmap("<leader>cR", "<cmd>RustLsp runnables<cr>", "Rust: Runnables")
						rmap("<leader>cD", "<cmd>RustLsp debuggables<cr>", "Rust: Debuggables")
						rmap("<leader>cC", "<cmd>RustLsp openCargo<cr>", "Rust: Open Cargo.toml")
					end,
					default_settings = {
						["rust-analyzer"] = {
							cargo = { allFeatures = true },
							check = { command = "clippy" },
							procMacro = { enable = true },
							inlayHints = {
								bindingModeHints = { enable = false },
								chainingHints = { enable = true },
								closingBraceHints = { enable = true, minLines = 25 },
								parameterHints = { enable = true },
								typeHints = { enable = true },
							},
						},
					},
				},
			}
		end,
	},

	-- Cargo.toml 依赖版本提示与补全
	{
		"saecki/crates.nvim",
		event = { "BufRead Cargo.toml" },
		opts = {
			lsp = {
				enabled = true,
				actions = true,
				completion = true,
				hover = true,
			},
		},
	},

	-- C/C++ (clangd) 增强：头文件/源文件切换、内存布局与类型层级查看
	{
		"p00f/clangd_extensions.nvim",
		ft = { "c", "cpp", "objc", "objcpp", "cuda" },
		opts = {
			ast = {
				role_icons = {
					type = "",
					declaration = "",
					expression = "",
					specifier = "",
					statement = "",
					["template argument"] = "",
				},
			},
		},
		keys = {
			{ "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", ft = { "c", "cpp", "cuda" }, desc = "C++: Switch Source/Header" },
		},
	},
}
