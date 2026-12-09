-- ================================
-- TODOs 美化和搜索增强
--
-- 支持以下关键词:
--
-- TODO: todo
-- NOTE: notes
-- WARN: warnings
-- ERROR: errors
-- BUG: fuck bugs
-- FIX: fix something
-- HACK: add some special tricks
-- PERF: improve performances
-- TEST: testing
--
-- 结合 trouble.nvim 可实现搜索增强
-- ================================

return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      keywords = {
        TODO = {
          icon = " ",
        },
        ERROR = {
          icon = " ",
          color = "error",
          alt = { "ISSUE", "CRASH" },
        },
        BUG = {
          icon = " ",
          color = "error",
          alt = {},
        },
        TEST = {
          icon = "󱖫 ",
          color = "test",
          alt = { "TESTING" },
        },
        PERF = {
          color = "perf",
        },
        HACK = {
          color = "hack",
        },
        FIX = {
          icon = "󰖷 ",
          color = "fix",
          alt = { "FIXED" },
        },
      },
      colors = {
        perf = { "#CBA6F8" },
        test = { "#A6E3A2" },
        fix = { "#94E2D6" },
        hack = { "#F5C2E8" },
      },
    },
    keys = {
      {
        "<leader>xt",
        function()
          -- "<cmd>TodoQuickFix<cr>"
          pcall(Snacks.picker.todo_comments)
        end,
        desc = "TODOs",
      },
      {
        "<leader>xT",
        function()
          -- "<cmd>TodoQuickFix<cr>"
          pcall(Snacks.picker.todo_comments, { keywords = { "FIX", "BUG", "ERROR" } })
        end,
        desc = "ERROR/BUG/FIX",
      },
    },
  },
}
