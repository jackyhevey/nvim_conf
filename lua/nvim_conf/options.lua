-- vim.g.lazyvim_python_lsp = "basedpyright"
-- vim.opt.clipboard:append("unnamedplus")
if vim.env.SSH_CONNECTION then
	vim.g.clipboard = "osc52"
end

vim.opt.fileencodings = "ucs-bom,utf-8,gbk,gb18030,big5,latin1"
-- vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.filetype.add({
	extension = {
		json = "jsonc",
		zsh = "sh",
	},
	filename = {
		[".zshrc"] = "sh",
		[".zshenv"] = "sh",
		[".zprofile"] = "sh",
		[".zlogin"] = "sh",
		[".zlogout"] = "sh",
	},
})
