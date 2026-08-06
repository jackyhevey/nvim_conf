local M = {}

function M.setup()
	-- vim.notify("nvim_conf as plugin")
	require("nvim_conf.options")
	require("nvim_conf.autocmds")
	require("nvim_conf.keymaps")
end

return M
