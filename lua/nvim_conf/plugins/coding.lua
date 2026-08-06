return {
	{
		"CRAG666/code_runner.nvim",
		event = "BufReadPost",
		keys = {
			{ mode = { "n", "v" }, "<leader>ce", "<cmd>RunFile<CR>", desc = "Code Execute" },
			{ mode = { "n", "v" }, "<leader>cq", "<cmd>RunClose<CR>", desc = "Code Execute Quit" },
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
				lua = "lua",
				typescript = "ts-node",
				rust = {
					"cd $dir &&",
					"cargo run -q",
				},
			},
		},
	},
}
