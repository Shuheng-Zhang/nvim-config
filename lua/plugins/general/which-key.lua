-- ================================
-- 快捷键提示
-- ================================

return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      mappings = vim.g.have_nerd_font,
      delay = 0,
    },
    config = function(_, opts)
      local wk = require("which-key")
      local key_groups = require("keymap").key_groups

      -- 添加键位组
      wk.add(key_groups)

      -- 应用配置
      wk.setup(opts)
    end,
  },
}
