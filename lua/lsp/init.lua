require("lsp.lspsettings")

-- 自动加载 lua/lsp/servers/ 目录下的所有 LSP 服务器配置
local servers_dir = vim.fn.stdpath("config") .. "/lua/lsp/servers"
if vim.uv.fs_stat(servers_dir) then
	for _, file in ipairs(vim.fn.readdir(servers_dir)) do
		if file:match("%.lua$") then
			local server_mod = "lsp.servers." .. file:gsub("%.lua$", "")
			pcall(require, server_mod)
		end
	end
end

