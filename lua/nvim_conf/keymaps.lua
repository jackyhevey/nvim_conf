-- stylua: ignore start
vim.keymap.set({ "i", "x", "n", "s" }, "<D-s>", "<cmd>w<cr><esc>", { desc = "Save File", noremap = true, silent = true })
vim.keymap.set({ "x", "n" }, "<leader>fw", "<cmd>w<cr><esc>", { desc = "Save File", noremap = true, silent = true })
vim.keymap.set({ "x", "n" }, "<leader>bw", "<cmd>w<cr><esc>", { desc = "Save File", noremap = true, silent = true })
vim.keymap.set({ "i", "x", "n", "s" }, "<D-n>", "<cmd>enew<cr><esc>", { desc = "New Buffer", noremap = true, silent = true })

local function delete_buffer_or_quit()
    local bufs = vim.tbl_filter(function(buf)
        return vim.bo[buf].buflisted
    end, vim.api.nvim_list_bufs())
    if #bufs == 1 then vim.cmd("quit") else vim.cmd("bdelete") end
end
vim.keymap.set({ "i", "x", "n", "s" }, "<D-w>", delete_buffer_or_quit, { desc = "Delete Current Buffer or Quit if last", noremap = true, silent = true, })
vim.keymap.set({ "x", "n", }, "<leader>bq", delete_buffer_or_quit, { desc = "Delete Current Buffer or Quit if last", noremap = true, silent = true, })

vim.keymap.set({ "i", "x", "n", "s", "t" }, "<c-`>", function() Snacks.terminal() end, { desc = "Terminal (cwd)" })
vim.keymap.set("x", "p", "pgvy", { desc = "Paste", noremap = true, silent = true })
vim.keymap.set("x", "P", "Pgvy", { desc = "Paste", noremap = true, silent = true })
vim.keymap.set('i', '<C-2>', '<C-@>', { noremap = true })
vim.keymap.set({ "n", "t" }, "<C-`>", "<C-/>", { remap = true })
vim.keymap.set({ "n", "t" }, "<D-j>", "<C-/>", { remap = true })

vim.keymap.set("n", "<leader>s<CR>", function() Snacks.picker.resume() end, { desc = "Resume Picker", silent = true, nowait = true, remap = false, })

vim.keymap.set("n", "<leader>xy", function()
  local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
  local diags = vim.diagnostic.get(0, { lnum = lnum })
  if #diags > 0 then
    vim.fn.setreg("+", diags[1].message)
  end
end, { desc = "Copy diagnostic message" })

local function get_current_nvim_config()
	-- 1. 优先检查 -u 参数
	local args = vim.v.argv
	for i, arg in ipairs(args) do
		if arg == "-u" and args[i + 1] then
			return args[i + 1]
		end
	end

	-- 2. 检查 $MYVIMRC 环境变量
	local myvimrc = os.getenv("MYVIMRC")
	if myvimrc and vim.uv.fs_stat(myvimrc) then
		return myvimrc
	end

	-- 3. 检查默认配置路径
	local config_dir = vim.fn.stdpath("config")
	local candidates = {
		config_dir .. "/init.lua",
		config_dir .. "/init.vim",
		config_dir .. "/lua/lazy.lua",
		config_dir .. "/lua/plugins.lua",
	}
	for _, path in ipairs(candidates) do
		local stat = vim.uv.fs_stat(path)
		if stat and stat.type == "file" then
			return path
		end
	end

	return nil
end

vim.keymap.set("n", "<leader>fs", function()
    local files = {
        get_current_nvim_config(),
        vim.fn.expand("~/.config/zellij/config.kdl"),
        vim.fn.expand("~/.config/kitty/kitty.conf"),
        vim.fn.expand("~/.config/alacritty/alacritty.toml"),
    }
    local existing = {}
    for _, f in ipairs(files) do
        local stat = vim.uv.fs_stat(f)
        if stat and stat.type == "file" then
            table.insert(existing, f)
        end
    end
    if #existing > 0 then
        vim.cmd(#existing > 1 and "args " .. table.concat(existing, " ") or "edit " .. existing[1])
    end
end, { desc = "打开配置文件", noremap = true, silent = true })


local closeable_filetypes = {
  "help",
  "qf",
  "trouble",
  "crunner",
  "noice",
  "snacks_picker_list",
  -- "NvimTree", "neo-tree", "oil", "lir", "toggleterm", "lazyterm",
  -- "spectre_panel", "aerial", "Outline", "neogitstatus", "lazygit",
  -- "startify", "dashboard", "alpha", "packer", "mason",
}

local float_filetypes = { noice = true, markdown = true, [""] = true }

---尝试关闭浮动窗口或指定 filetype 的 buffer
---@return boolean handled 是否处理了（处理了调用方就不用再做兜底）
local function close_special()
  -- 优先级 1：浮动窗口
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_config(win).relative == "win" then
      local buf = vim.api.nvim_win_get_buf(win)
      if float_filetypes[vim.bo[buf].filetype] and vim.bo[buf].buftype == "nofile" then
        vim.api.nvim_input("hl")
        return true
      end
    end
  end

  -- 优先级 2：指定 filetype 的 buffer
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.tbl_contains(closeable_filetypes, vim.bo[buf].filetype) then
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
      return true
    end
  end

  return false
end

vim.keymap.set("n", "q", function()
  -- 录制或执行宏时，放行原生 q
  if vim.fn.reg_recording() ~= "" or vim.fn.reg_executing() ~= "" then
    return vim.cmd("normal! q")
  end

  if close_special() then
    return
  end

  -- 兜底：开始录制宏
  vim.defer_fn(function()
    vim.api.nvim_feedkeys("q", "n", false)
  end, 0)
end, { desc = "Close help/crunner/float, else record macro q" })

vim.keymap.set("n", "<Esc>", function()
  if close_special() then
    return
  end

  -- 兜底：清除搜索高亮
  vim.cmd("noh")
  -- LazyVim.cmp.actions.snippet_stop()
end, { desc = "Close help/crunner/float, else :noh" })

vim.keymap.set("c", "<C-j>", "<C-n>", { remap = true })
vim.keymap.set("c", "<C-k>", "<C-p>", { remap = true })
vim.keymap.set({ "i", "c" }, "<C-a>", "<Home>")
vim.keymap.set({ "i", "c" }, "<C-e>", "<End>")
vim.keymap.set({ "i", "c" }, "<C-d>", "<Del>")
vim.keymap.set({ "i", "c" }, "<M-f>", "<C-Right>")
vim.keymap.set("c", "<C-b>", "<Left>")
vim.keymap.set("c", "<C-f>", "<Right>")
vim.keymap.set("c", "<C-o>", "<C-f>")

pcall(LazyVim.on_very_lazy, function()
  vim.keymap.del("n", "<S-h>")
  vim.keymap.del("n", "<S-l>")
end)
