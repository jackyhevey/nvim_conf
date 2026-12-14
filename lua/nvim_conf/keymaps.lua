-- stylua: ignore start
if vim.fn.has("mac") == 1 then
  vim.keymap.set({ "i", "x", "n", "s" }, "<D-s>", "<cmd>w<cr><esc>", { desc = "Save File", noremap = true, silent = true })
  vim.keymap.set({ "i", "x", "n", "s" }, "<D-n>", "<cmd>enew<cr><esc>", { desc = "New Buffer", noremap = true, silent = true })

  local function delete_buffer_or_quit()
      local bufs = vim.tbl_filter(function(buf)
          return vim.bo[buf].buflisted
      end, vim.api.nvim_list_bufs())

      if #bufs == 1 then
          vim.cmd("quit")
      else
          vim.cmd("bdelete")
      end
  end
  vim.keymap.set({ "i", "x", "n", "s" }, "<D-w>", delete_buffer_or_quit, { desc = "Delete Current Buffer or Quit if last", noremap = true, silent = true, })
end
vim.keymap.set({ "i", "x", "n", "s", "t" }, "<c-`>", function() Snacks.terminal() end, { desc = "Terminal (cwd)" })
vim.keymap.set("n", "<leader>fs", "<cmd>e " .. vim.fn.stdpath('config') .. "/init.lua<CR>", { desc = "edit nvim config", noremap = true, silent = true })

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
