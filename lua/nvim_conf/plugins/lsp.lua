return {
	{
		"folke/snacks.nvim",
		opts = {
			picker = {
				kinds = {
					codelens = { -- 只匹配 kind = "codelens" 的调用
						focus = "list",
					},
					codeaction = {
						focus = "list",
					},
				},
				sources = {
					grep = { args = { "-i" } },
				},
			},
		},
	},
}
