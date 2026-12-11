-- ================================
-- 面包屑(breadcrumbs)导航栏
-- ================================

return {
  {
    "Bekaboo/dropbar.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      bar = {
        enable = function(buf, win, _)
          local ft = vim.bo[buf].filetype

          -- Buffer 类型为 oil/snacks_dashboard/lazy 时停用导航栏
          if ft == "oil" or ft == "snacks_dashboard" or ft == "lazy" then
            return false
          end

          -- Buffer 类型为 help 或 Buffer 无类型时停用导航栏
          if vim.fn.win_gettype(win) ~= "" or vim.bo[buf].ft == "help" then
            return false
          end

          -- 文件容量大于 1M 时停用导航栏
          local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
          if stat and stat.size > 1024 * 1024 then
            return false
          end

          -- 有 treesitter parser、LSP documentSymbol、markdown 时启用导航栏
          if ft == "markdown" then
            return true
          end

          local ok, parser = pcall(vim.treesitter.get_parser, buf)
          return (ok and parser ~= nil)
            or #vim.lsp.get_clients({ bufnr = buf, method = "textDocument/documentSymbol" }) > 0
        end,
      },
    },
    config = function(_, opts)
      require("dropbar").setup(opts)
    end,
    keys = {
      {
        "<leader>f;",
        function()
          require("dropbar.api").pick()
        end,
        desc = "Find symbol in winbar",
      },
      {
        "[;",
        function()
          require("dropbar.api").goto_context_start()
        end,
        desc = "Goto context start",
      },
      {
        "];",
        function()
          require("dropbar.api").select_next_context()
        end,
        desc = "Select next context",
      },
    },
  },
}
