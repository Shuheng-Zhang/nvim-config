-- ==========================================
-- Git 集成(Diffview)
--
-- 查看 Git 版本中所有已修改文件的差异
-- 并允许快速切换
-- ==========================================

return {
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      enhanced_diff_hl = true, -- 词级增强 diff 高亮(默认整行染色,这个更好看)
      use_icons = true,
      view = {
        -- 冲突编辑器:LOCAL | BASE | REMOTE 三栏(可改 "diff4" 四栏 / "diff1_plain" 单栏速览)
        merge_tool = {
          layout = "diff3",
          disable_diagnostics = true, -- 冲突面板里 LSP 诊断只是噪音
          winbar_info = true, -- winbar 显示冲突计数(仅作用于 diffview 自己的窗口)
        },
      },
      file_panel = {
        position = "left",
        width = 35,
        listing_style = "tree", -- 改动文件按目录分组
        tree_options = { flatten_dirs = true, folder_statuses = "only_folded" },
      },
      file_history_panel = {
        position = "top",
        height = 14,
      },
      hooks = {
        -- 关键集成点:diffview 的每个 diff 缓冲区里把 gitsigns 摘掉
        -- (整个窗格本身就是 diff,gitsigns 再画一套 ┃ 标记属于重复噪音)
        diff_buf_read = function(bufnr)
          require("gitsigns").detach(bufnr)
          vim.wo.spell = false
        end,
      },
    },
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewRefresh",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewFileHistory",
    },
    keys = {
      { "<leader>gf", "<CMD>DiffviewFileHistory %<CR>", desc = "Show Git History(Buffer)" },
      {
        "<leader>df",
        "<CMD>DiffviewFileHistory<CR>",
        mode = { "n", "x" },
        desc = "Show Git History(Selected Lines)",
      },
      { "<leader>gh", "<CMD>DiffviewOpen<CR>", desc = "Show all Diffs" },
      { "<leader>gx", "<CMD>DiffviewClose<CR>", desc = "Close DiffView" },
      { "<leader>gr", "<CMD>DiffviewRefresh<CR>", desc = "Diffview Refresh" },
    },
  },
}
