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
