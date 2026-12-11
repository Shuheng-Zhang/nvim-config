-- ================================
-- 增强底层交互
--
-- 处理消息系统、补全弹出菜单
-- 和 LSP 的UI及交互
-- ================================

return {
  {
    "folke/noice.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    event = "VeryLazy",
    opts = {
      lsp = {
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
        -- 停用 Signature 渲染, 由 blink.cmp 处理
        signature = { enabled = false },
      },
      presets = {
        lsp_doc_border = true,
        long_message_to_split = true,
      },

      -- 启用命令行UI交互增强
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
      },
      -- 启用消息系统UI增强
      messages = {
        enabled = true,
        -- 普通消息使用 mini
        view = "mini",

        -- 错误消息使用 popup
        view_error = "popup",

        -- 警告消息使用 mini
        view_warn = "mini",

        -- 消息历史
        view_history = "messages",

        -- 搜索计数
        view_search = "virtualtext",
      },
      -- 启用补全弹出菜单UI交互增强
      popupmenu = {
        enabled = true,
        backend = "nui",
      },
      -- 不接管通知系统(vim.notify)
      notify = {
        enabled = false,
      },
    },
  },
}
