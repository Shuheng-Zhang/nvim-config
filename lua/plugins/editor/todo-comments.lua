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
        ERROR = {
          icon = " ",
          color = "error",
          alt = { "ISSUE", "FIX", "FIXME" }
        },
        TEST = {
          icon = " ",
          color = "test",
          alt = { "TESTING" }
        },
        PERF = {
          color = "perf"
        },
        HACK = {
          color = "hack"
        }

      },
      colors = {
        perf = { "#CBA6F8" },
        test = { "#A6E3A2" },
        hack = { "#F5C2E8" }
      }
    },
		-- keys = {
		-- 	{ "<leader>xt", "<cmd>TodoQuickFix<cr>", desc = "Todo (Quickfix)" },
		-- },
	},
}
