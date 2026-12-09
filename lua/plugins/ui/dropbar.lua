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

          -- 有 treesitter parser、LSP documentSymbol、markdown、terminal 时启用导航栏
          return vim.bo[buf].bt == "terminal"
            or vim.bo[buf].ft == "markdown"
            or pcall(vim.treesitter.get_parser, buf)
            or not vim.tbl_isempty(vim.lsp.get_clients({
              bufnr = buf,
              method = "textDocument/documentSymbol",
            }))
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
