return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = function(_, opts)
			-- 在 treesitter 配置中自定义高亮
			-- vim.api.nvim_set_hl(0, "Comment", { italic = true })
			vim.api.nvim_set_hl(0, "@lsp.type.variable", { link = "@variable" })
			vim.api.nvim_set_hl(0, "@lsp.mod.controlFlow.rust", { link = "@keyword.conditional" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.macro.defaultLibrary.rust", { link = "@type.builtin" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.struct.defaultLibrary.rust", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.enum.defaultLibrary.rust", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.enumMember.defaultLibrary.rust", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.enum.declaration.rust", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.type.builtinType.rust", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.decorator.attribute.rust", { link = "@lsp.type.function.rust" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.attributeBracket.attribute.rust", { link = "@lsp.type.function.rust" })
			vim.api.nvim_set_hl(0, "@lsp.type.enum.rust", { link = "@lsp.type.namespace.rust" })
			vim.api.nvim_set_hl(0, "@lsp.typemod.class.defaultLibrary", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.type.parameter", { link = "@variable" })
			-- vim.api.nvim_set_hl(0, "@type.builtin", { link = "@type" })
			vim.api.nvim_set_hl(0, "@lsp.type.table.toml", { link = "@module" })
			vim.api.nvim_set_hl(0, "@string.documentation.python", { link = "Comment" })
			-- vim.api.nvim_set_hl(0, "@lsp.type.macro.rust", { link = "@lsp.type.function.rust" })
			-- vim.api.nvim_set_hl(0, "@lsp.type.enumMember.rust", { link = "@lsp.type.namespace.rust" })
			-- vim.api.nvim_set_hl(0, "Keyword", { link = "Include" })
			-- vim.api.nvim_set_hl(0, "Operator", { link = "Include" })
			return opts
		end,
	},
}
