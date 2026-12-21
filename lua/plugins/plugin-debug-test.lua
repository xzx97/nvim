return {
	-- 现代化断点调试栈：nvim-dap + 极简单面板 nvim-dap-view + 变量内联值显示
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{
				"igorlfs/nvim-dap-view",
				opts = {
					winbar = {
						show = true,
						sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl" },
						default_section = "scopes",
						controls = { enabled = true },
					},
					windows = {
						size = 0.28,
						position = "below",
					},
					auto_toggle = true,
				},
			},
			{
				"theHamsta/nvim-dap-virtual-text",
				opts = { commented = true },
			},
			"mfussenegger/nvim-dap-python",
		},
		keys = {
			{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP: Toggle Breakpoint" },
			{
				"<leader>dB",
				function()
					require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				desc = "DAP: Conditional Breakpoint",
			},
			{ "<leader>dc", function() require("dap").continue() end, desc = "DAP: Continue / Start" },
			{ "<leader>dn", function() require("dap").step_over() end, desc = "DAP: Step Over" },
			{ "<leader>di", function() require("dap").step_into() end, desc = "DAP: Step Into" },
			{ "<leader>do", function() require("dap").step_out() end, desc = "DAP: Step Out" },
			{ "<leader>dt", function() require("dap").terminate() end, desc = "DAP: Terminate" },
			{ "<leader>du", "<cmd>DapViewToggle<cr>", desc = "DAP: Toggle View" },
			{ "<leader>dw", "<cmd>DapViewWatch<cr>", desc = "DAP: Add Watch" },
		},
		config = function()
			local dap = require("dap")
			local ok_view, dv = pcall(require, "dap-view")

			-- 调试开始/结束自动开合极简底栏面板
			if ok_view then
				dap.listeners.before.attach["dap-view-config"] = function()
					dv.open()
				end
				dap.listeners.before.launch["dap-view-config"] = function()
					dv.open()
				end
				dap.listeners.before.event_terminated["dap-view-config"] = function()
					dv.close()
				end
				dap.listeners.before.event_exited["dap-view-config"] = function()
					dv.close()
				end
			end

			-- 断点符号美化
			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
			vim.fn.sign_define("DapStopped", { text = "➜", texthl = "DiagnosticInfo", linehl = "CursorLine" })

			-- 自动对接 Mason 安装的 codelldb (C / C++ / Rust)
			local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/codelldb"
			local codelldb_cmd = vim.fn.executable(mason_bin) == 1 and mason_bin or "codelldb"
			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = codelldb_cmd,
					args = { "--port", "${port}" },
				},
			}
			dap.configurations.cpp = {
				{
					name = "Launch C/C++ (codelldb)",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
				},
			}
			dap.configurations.c = dap.configurations.cpp

			-- 自动对接 debugpy (优先 uv 独立虚拟环境，其次 Mason，最后回退系统 python3)
			local uv_debugpy = vim.fn.stdpath("data") .. "/debugpy-venv/bin/python"
			local mason_debugpy = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
			local py_bin = "python3"
			if vim.fn.executable(uv_debugpy) == 1 then
				py_bin = uv_debugpy
			elseif vim.fn.executable(mason_debugpy) == 1 then
				py_bin = mason_debugpy
			end
			local ok_py, dap_py = pcall(require, "dap-python")
			if ok_py then
				dap_py.setup(py_bin)
			end
		end,
	},

	-- 单元测试运行与验证闭环（验证 AI 改动是否真正跑通）
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/neotest-python",
		},
		keys = {
			{ "<leader>tt", function() require("neotest").run.run() end, desc = "Test: Run Nearest" },
			{ "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Test: Run File" },
			{ "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Test: Debug Nearest (DAP)" },
			{ "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Test: Toggle Summary" },
			{ "<leader>to", function() require("neotest").output_panel.toggle() end, desc = "Test: Toggle Output Panel" },
		},
		config = function()
			local adapters = {
				require("neotest-python")({
					dap = { justMyCode = false },
				}),
			}
			local ok_rust, rust_adapter = pcall(require, "rustaceanvim.neotest")
			if ok_rust then
				table.insert(adapters, rust_adapter)
			end
			require("neotest").setup({
				adapters = adapters,
			})
		end,
	},
}
