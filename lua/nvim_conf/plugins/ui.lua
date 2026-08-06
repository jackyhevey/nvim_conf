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
}
