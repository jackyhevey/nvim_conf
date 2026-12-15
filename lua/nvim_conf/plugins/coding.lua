return {
	{
		"CRAG666/code_runner.nvim",
		event = "BufReadPost",
		keys = {
			{
				mode = { "n", "v" },
				"<leader>ce",
				function()
					if vim.bo.filetype == "lua" then
						local ok, _ = pcall(require("snacks").debug.run)
						if not ok then
							vim.cmd("RunFile")
						end
					else
						vim.cmd("RunFile")
					end
				end,
				desc = "Code Execute",
			},
			{ mode = { "n", "v" }, "<leader>cq", "<cmd>RunClose<CR>", desc = "Code Execute Quit" },
			-- {
			--   mode = "n", -- 只对普通模式生效
			--   "q",
			--   function()
			--     -- 检测是否有 crunner 类型的缓冲区
			--     local has_crunner = false
			--     for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			--       if vim.bo[buf].filetype == "crunner" then
			--         has_crunner = true
			--         break
			--       end
			--     end
			--
			--     if has_crunner then
			--       -- 关闭运行面板（使用插件提供的命令）
			--       vim.cmd("RunClose")
			--     else
			--       -- 执行原生的 q（开始录制宏到寄存器 q）
			--       vim.defer_fn(function()
			--         vim.api.nvim_feedkeys("q", "n", false)
			--       end, 0)
			--     end
			--   end,
			--   desc = "Close runner if open, else q",
			-- },
		},
		opts = {
			focus = false,
			before_run_filetype = function()
				if vim.bo.modified then
					vim.cmd("write")
				end
			end,
			filetype = {
				python = function()
					local ok, venv = pcall(function()
						return require("venv-selector").python()
					end)
					if ok and venv and venv ~= "" then
						return venv .. " -u"
					end
					return "python3 -u"
				end,
				-- lua = function()
				--   require("snacks").debug.run()
				-- end,
				typescript = "ts-node",
				rust = {
					"cd $dir &&",
					"cargo run -q",
				},
			},
		},
	},
}
