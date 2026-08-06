return {
	{
		"nvim-treesitter/nvim-treesitter",
		optional = true,
		opts = { ensure_installed = { "bash", "fish" } },
	},
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				bashls = {
					filetypes = { "sh", "bash", "zsh" },
				},
				fish_lsp = {},
			},
		},
	},
	{
		"mason-org/mason.nvim",
		opts = {
			ensure_installed = { "shellcheck", "shfmt" },
		},
	},
}
