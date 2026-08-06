return {
	{
		"akinsho/bufferline.nvim",
		optional = true,
		keys = {
      -- stylua: ignore start
      { "]b", function() vim.cmd("bnext " .. vim.v.count1) end, desc = "Next buffer", },
      { "[b", function() vim.cmd("bprev " .. vim.v.count1) end, desc = "Previous buffer", },
      { "L",  function() vim.cmd("bnext " .. vim.v.count1) end, desc = "Next buffer", },
      { "H",  function() vim.cmd("bprev " .. vim.v.count1) end, desc = "Previous buffer", },
      { "gt", function() vim.cmd("bnext " .. vim.v.count1) end, desc = "Next buffer", },
      { "gT", function() vim.cmd("bprev " .. vim.v.count1) end, desc = "Previous buffer", },
		},
		opts = {
			options = {
				always_show_bufferline = true,
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		opts_extend = { "sections.lualine_x" },
		opts = {
			sections = {
				lualine_x = {
					{
						function()
							local ok, path = pcall(function()
								return require("venv-selector").python()
							end)
							return (ok and path and path ~= "")
									and (" %s"):format(vim.fn.fnamemodify(path, ":h:h:h:t"))
								or ""
						end,
						cond = function()
							local ok, _ = pcall(require, "venv-selector")
							return vim.bo.filetype == "python" and ok
						end,
						color = function()
							return { fg = Snacks.util.color("Debug") }
						end,
						-- on_click = function()
						--   vim.cmd([[VenvSelect]])
						-- end,
					},
				},
			},
		},
	},
}
