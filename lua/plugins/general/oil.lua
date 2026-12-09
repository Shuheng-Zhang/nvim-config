-- ================================
-- VIM-liked 文件浏览器
--
-- 提供 VIM 模式的文件管理
-- ================================

return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      float = {
        border = "rounded",
        padding = 4,
      },
      win_options = {
        number = false,
        relativenumber = false,
      },
      keymaps = {
        ["q"] = { mode = "n", "actions.close" },
      },
    },
    keys = {
      {
        "<leader>o",
        function()
          local oil = require("oil")
          oil.toggle_float(nil, { preview = {} })
        end,
        desc = "File Explorer(VIM-liked)",
      },
    },
  },
}
