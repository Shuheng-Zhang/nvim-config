-- ================================
-- 标签栏
-- ================================

return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    event = {
      "BufReadPost",
      "BufNewFile",
    },
    opts = {
      options = {
        mode = "buffers",
        separator_style = { "|", "|" },
        show_tab_indicators = true,
        show_buffer_close_icons = false,
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,
        indicator = {
          style = "underline",
        },
      },
    },
  },
}
