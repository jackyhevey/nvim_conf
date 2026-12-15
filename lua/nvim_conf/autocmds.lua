vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("TerminalBufferKeymaps", { clear = true }),
	pattern = "*",
	callback = function(args)
		local buf = args.buf
		vim.keymap.set("n", "q", "<CMD>close<CR>", { buffer = buf, noremap = true })
		vim.keymap.set("n", "<Esc>", "<CMD>close<CR>", { buffer = buf, noremap = true })
	end,
})

vim.api.nvim_create_autocmd("FocusLost", {
	group = vim.api.nvim_create_augroup("AutoSaveOnFocusLost", { clear = true }),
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

		-- 💾 安全写入：延迟执行前先校验 buffer 仍有效，再在 buf 上下文里写入
		vim.schedule(function()
			if not vim.api.nvim_buf_is_valid(buf) then
				return
			end
			if not vim.bo[buf].modified then
				return
			end
			vim.api.nvim_buf_call(buf, function()
				vim.cmd("silent! write")
			end)
		end)
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("RustFormatOptions", { clear = true }),
	pattern = "rust",
	callback = function()
		vim.opt.formatoptions = vim.opt.formatoptions - "o"
	end,
})

vim.api.nvim_create_autocmd({ "BufReadPost" }, {
	group = vim.api.nvim_create_augroup("TodoCommentsHighlightOnRead", { clear = true }),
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

vim.api.nvim_create_autocmd("WinEnter", {
	group = vim.api.nvim_create_augroup("FloatingReadonlyCloseKeys", { clear = true }),
	callback = function()
		local buf = vim.api.nvim_get_current_buf()
		local win = vim.api.nvim_get_current_win()
		local config = vim.api.nvim_win_get_config(win)

		if
			config.relative ~= ""
			and (vim.bo[buf].filetype == "" and vim.bo[buf].filetype ~= "snacks_dashboard" or vim.bo[buf].filetype == "markdown")
			and vim.bo[buf].buftype == "nofile"
			and (vim.bo[buf].readonly or not vim.bo[buf].modifiable)
		then
			vim.keymap.set("n", "<Esc>", "<CMD>close<CR>", { buffer = buf, noremap = true, silent = true })
			vim.keymap.set("n", "q", "<CMD>close<CR>", { buffer = buf, noremap = true, silent = true })
		end
	end,
})

vim.api.nvim_create_autocmd({ "BufReadPost" }, {
	group = vim.api.nvim_create_augroup("NeotestOutputOnTestFileRead", { clear = true }),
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

if os.getenv("SSH_TTY") == nil then
	vim.api.nvim_create_autocmd("FocusGained", {
		group = vim.api.nvim_create_augroup("TrimClipboardOnFocusGained", { clear = true }),
		callback = function()
			vim.fn.setreg("+", vim.trim(vim.fn.getreg("+")))
		end,
	})
end

vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("TerminalUnmapCtrlHLCtrlL", { clear = true }),
	callback = function(event)
		local buf = event.buf
		-- 在这个 terminal buffer 里“取消/覆盖” Ctrl-h / Ctrl-l
		vim.keymap.set("t", "<C-h>", "<C-h>", { buffer = buf, remap = false })
		vim.keymap.set("t", "<C-l>", "<C-l>", { buffer = buf, remap = false })
	end,
})
