return {
	{
		"LazyVim/LazyVim",
		optional = true,
		opts = {
			-- colorscheme = "tokyonight",
			colorscheme = "catppuccin-mocha",
		},
	},
	{
		"folke/tokyonight.nvim",
		optional = true,
		opts = {
			style = "moon",
			transparent = true,
		},
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		opts = {
			transparent_background = true,
			flavour = "mocha", -- latte, frappe, macchiato, mocha
			term_colors = true,
			-- float = {
			--   transparent = true, -- enable transparent floating windows
			--   solid = false, -- use solid styling for floating windows, see |winborder|
			-- },
			-- dim_inactive = {
			--   enabled = false,
			--   shade = "dark",
			--   percentage = 0.15,
			-- },
		},
	},
}
