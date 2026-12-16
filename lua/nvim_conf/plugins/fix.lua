return {
	{
		"folke/todo-comments.nvim",
		url = "https://github.com/jackyhevey/todo-comments.nvim",
		optional = true,
		opts = {
			keywords = { TODO = { alt = { "todo!", "TODO:", "TODO" } } },
			-- for rust todo!
			highlight = {
				keyword = "bg",
				pattern = [[<(KEYWORDS)\s*:?]],
			},
			search = {
				pattern = [[\b(KEYWORDS)\b]],
			},
		},
	},
}
