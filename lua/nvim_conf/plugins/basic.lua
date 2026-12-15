return {
	{
		"mason-org/mason.nvim",
		optional = true,
		opts = {
			pip = { install_args = { "-i", "https://pypi.tuna.tsinghua.edu.cn/simple" } },
			npm = { install_args = { "--registry", "http://registry.npmmirror.com" } },
			max_concurrent_installers = 8,
			-- ensure_installed = { "tree-sitter-cli@v0.25.10" },
		},
	},
	{
		"jackyhevey/im-select.nvim",
		event = { "InsertEnter", "CmdlineEnter" },
		cond = not vim.env.SSH_CONNECTION,
		opts = {
			keep_quiet_on_no_binary = true,
			set_previous_events = {},
		},
	},
	{
		"parsifa1/smartab.nvim",
		event = "InsertEnter",
		opts = {
			skips = { "string_content" },
			mapping = "<tab>",
			backward_mapping = "<S-tab>",
			behavior = "nested",
			pairs = {
				{ open = "(", close = ")" },
				{ open = "[", close = "]" },
				{ open = "{", close = "}" },
				{ open = "<", close = ">" },
				{ open = "'", close = "'" },
				{ open = '"', close = '"' },
				{ open = "`", close = "`" },
			},
			exclude_filetype = {},
		},
	},
	{
		"lambdalisue/vim-suda",
		event = "BufReadPost",
	},
	{
		"smoka7/hop.nvim",
		vscode = true,
		version = "*",
		keys = {
			{ "gw", mode = { "n", "x" }, "<CMD>HopWord<cr>", desc = "Jump Word" },
		},
		opts = {
			keys = "etovxqpdygfblzhckisuran",
		},
	},
	{
		"folke/flash.nvim",
		optional = true,
    -- stylua: ignore
    keys = {
          -- Simulate nvim-treesitter incremental selection
          { "<c-]>", mode = { "n", "o", "x" },
            function()
              require("flash").treesitter({
                actions = {
                  ["<c-]>"] = "next",
                  ["<BS>"] = "prev"
                }
              })
            end, desc = "Treesitter Incremental Selection" },
          },
		-- opts = {
		--   modes = {
		--     search = {
		--       enabled = false, -- 关键：让 / ? 搜索默认带 Flash 标签
		--     },
		--   },
		-- },
	},
}
