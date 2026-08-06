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

vim.keymap.set("n", "q", function()
  local closeable_filetypes = {
    "help",
    "qf",
    "trouble", -- 你已有的
    "crunner",
    "snacks_picker_list",
    -- "NvimTree",
    -- "neo-tree",
    -- "oil",
    -- "lir",
    -- "toggleterm",
    -- "lazyterm",
    -- "spectre_panel",
    -- "aerial",
    -- "Outline",
    -- "neogitstatus",
    -- "lazygit",
    -- "startify",
    -- "dashboard",
    -- "alpha",
    -- "packer",
    -- "mason",
  }

  -- 优先级 1：关闭浮动窗口
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_config(win).relative ~= "" then
      local buf = vim.api.nvim_win_get_buf(win)
      if
        (vim.bo[buf].filetype == "noice" or vim.bo[buf].filetype == "markdown" or vim.bo[buf].filetype == "")
        and vim.bo[buf].buftype == "nofile"
      then
        vim.api.nvim_input("hl")
        return
      end
    end
  end

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.tbl_contains(closeable_filetypes, vim.bo[buf].filetype) then
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
      return
    end
  end

  vim.defer_fn(function()
    vim.api.nvim_feedkeys("q", "n", false)
  end, 0)
end, { desc = "Close help or crunner, else record macro q" })
