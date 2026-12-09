-- ================================
-- 代码大纲侧边栏
--
-- 基于 LSP 以树状结构显示各种
-- 代码符号
-- ================================

return {
  {
    "hedyhli/outline.nvim",
    lazy = true,
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>lo", "<cmd>Outline<CR>", desc = "Toggle outline" },
    },
    opts = {
      -- Your setup opts here
    },
  },
}
