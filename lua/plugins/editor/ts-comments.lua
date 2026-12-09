-- ================================
-- Neovim 注释增强
-- ================================

return {
  {
    "folke/ts-comments.nvim",
    opts = {},
    event = { "BufReadPost", "BufNewFile" },
  },
}
