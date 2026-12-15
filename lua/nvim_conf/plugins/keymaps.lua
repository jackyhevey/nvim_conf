return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- stylua: ignore
        ["*"] = {
          keys= {
              { "]]", function() Snacks.words.jump(vim.v.count1, true) end, has = "documentHighlight", desc = "Next Reference", enabled = function() return Snacks.words.is_enabled() end },
              { "[[", function() Snacks.words.jump(-vim.v.count1, true) end, has = "documentHighlight", desc = "Prev Reference", enabled = function() return Snacks.words.is_enabled() end },
          },
        } ,
      },
    },
  },
  {
    "m4xshen/hardtime.nvim",
    lazy = false,
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ["*"] = {
          -- stylua: ignore
          keys = {
            { "g.", vim.lsp.codelens.run, desc = "Run Codelens", mode = { "n", "x" }, has = "codeLens" },
          },
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    version = "^1",
    opts = {
      keymap = {
        ["<C-J>"] = { "select_next", "fallback" },
        ["<C-K>"] = { "select_prev", "fallback" },
        ["<C-U>"] = { "scroll_documentation_up", "fallback" },
        ["<C-D>"] = { "scroll_documentation_down", "fallback" },
        ["<C-f>"] = { "fallback" },
        ["<C-b>"] = { "fallback" },
      },
      -- signature = { enabled = true },
      completion = {
        menu = {
          draw = {
            -- columns = {
            --   { "kind_icon" },
            --   { "kind" },
            --   { "label" },
            --   -- { "label_description" },
            --   -- { "source_name" },
            -- },
            -- columns = { { "kind_icon", "kind", gap = 1 }, { "label" } },
            components = {
              label_description = { width = { max = 25 } },
              label = {
                width = { max = 15 },
                -- text = function(ctx)
                --   local detail = ctx.label_description or ""
                --   -- 检查 kind 是否为 Function (3) 或 Method (2)
                --   if ctx.item.kind == 3 or ctx.item.kind == 2 then
                --     local label = ctx.label:gsub("%(.*$", "")
                --     if detail:match("^fn") then
                --       detail = detail:gsub("^fn", label, 1)
                --       return detail
                --     end
                --   end
                --   return detail ~= "" and detail or ctx.label
                -- end,
              },
            },
          },
        },
      },
      sources = {
        -- default = function()
        --   return { "lsp", "buffer", "path" }
        -- end,
        providers = {
          lsp = {
            score_offset = 5,
            fallbacks = {},
          },
          buffer = {
            score_offset = -5,
            min_keyword_length = 2,
          },
        },
      },
    },
  },
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        hover = {
          opts = {
            win_options = {
              cursorline = false, -- 关闭当前行高亮
              -- conceallevel = 0, -- 显示所有标记
              -- concealcursor = "", -- 不在当前行隐藏
              -- list = false, -- 关闭不可见字符显示（如制表符）
              -- wrap = true, -- 保持自动换行，方便阅读
              -- linebreak = true,
              -- breakindent = true,
              -- -- 让高亮统一，更干净
              -- winhighlight = {
              --   Normal = "Normal",
              --   CursorLine = "Normal",
              -- },
            },
            buf_options = {
              buftype = "nofile", -- 保持 nofile
              -- filetype = "markdown", -- ⭐ 改为 markdown
              -- 或自定义
              -- filetype = "noice",
            },
          },
        },
      },
    },
    -- stylua: ignore
    keys={
      -- { "<c-f>", false },
      -- { "<c-b>", false },
      { "<c-f>", function() return "<right>" end, silent = true, expr = true, desc = "Right in Insert Mode", mode = {"i"} },
      { "<c-b>", function() return "<left>" end, silent = true, expr = true, desc = "Left in Insert Mode", mode = {"i"} },
      -- { "<c-f>", function() if not require("noice.lsp").scroll(4) then return "<c-f>" end end, silent = true, expr = true, desc = "Scroll Forward", mode = {"n", "s"} },
      -- { "<c-b>", function() if not require("noice.lsp").scroll(-4) then return "<c-b>" end end, silent = true, expr = true, desc = "Scroll Backward", mode = {"n", "s"}},
      { "<c-d>", function() if not require("noice.lsp").scroll(2) then return "<c-d>" end end, silent = true, expr = true, desc = "Scroll Forward", mode = {"n", "s"} },
      { "<c-u>", function() if not require("noice.lsp").scroll(-2) then return "<c-u>" end end, silent = true, expr = true, desc = "Scroll Backward", mode = {"n", "s"}},
    },
  },
  {
    "folke/which-key.nvim",
    -- opts_extend = { "spec" },
    opts = {
      keys = {
        scroll_down = "<a-l>", -- binding to scroll down inside the popup
        scroll_up = "<a-h>", -- binding to scroll up inside the popup
      },
      spec = {
        {
          mode = { "n", "x" },
          {
            "<leader>h",
            function()
              if vim.bo.filetype == "snacks_dashboard" then
                require("utils").close()
              else
                require("snacks").dashboard()
              end
            end,
            icon = "",
            desc = "Home Screen",
          },
        },
      },
    },
  },
}
