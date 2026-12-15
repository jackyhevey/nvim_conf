-- auto save file when FocusLost
vim.api.nvim_create_autocmd("FocusLost", {
	callback = function(event)
		local buf = event.buf
		-- 🚫 过滤不该保存的 buffer
		if
			vim.bo[buf].buftype ~= ""
			or vim.fn.bufname(buf) == ""
			or not vim.bo[buf].modifiable
			or vim.bo[buf].readonly
		then
			return
		end

		-- 🚫 没有修改就不保存
		if not vim.bo[buf].modified then
			return
		end

		-- 💾 安全写入
		vim.api.nvim_buf_call(buf, function()
			vim.schedule(function()
				vim.cmd("silent! write")
			end)
		end)
	end,
})

-- update todo when file open from file picker and :edit
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
	callback = function()
		if vim.bo[0].filetype == "" or vim.bo[0].buftype ~= "" then
			return
		end

		local ok, hl = pcall(require, "todo-comments.highlight")
		if ok and hl and hl.attach then
			-- 延迟一点执行，等 treesitter 初始化完成
			vim.schedule(function()
				hl.update()
			end)
		end
	end,
})

-- show output when it is a test
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
	pattern = { "*.rs", "*.py" }, -- 按你的语言改
	callback = function()
		local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
		local has_test = false
		for _, l in ipairs(lines) do
			if string.match(l, "%Stest%S") then
				has_test = true
				break
			end
		end
		if has_test then
			local ok, neotest = pcall(require, "neotest")
			if ok then
				vim.defer_fn(function()
					neotest.output.open({ enter = false, auto_close = true })
				end, 300)
			end
		end
	end,
})

-- show line when line count less than 99
vim.api.nvim_create_autocmd({ "BufWinEnter", "TextChanged", "TextChangedI" }, {
	group = vim.api.nvim_create_augroup("LineNumberLimits", { clear = true }),
	pattern = "*",
	callback = function(args)
		local bufnr = args.buf
		if vim.bo[bufnr].buftype ~= "" then
			return
		end
		local line_count = vim.api.nvim_buf_line_count(bufnr)
		if line_count > 99 then
			vim.opt_local.number = false
		end
	end,
})
