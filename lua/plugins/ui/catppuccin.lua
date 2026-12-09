-- ================================
-- Catppuccin 全局主题
-- ================================

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        term_colors = true,
        transparent_background = true,
        background = {
          light = "mocha",
          dark = "mocha",
        },
        float = {
          transparent = true,
          solid = false,
        },
        auto_integrations = true,
        integrations = {
          dap = true,
          dap_ui = true,
          noice = true,
          mason = true,
          gitsigns = true,
          flash = true,
          ufo = true,
          dropbar = { color_mode = true },
          render_markdown = true,
          blink_cmp = {
            style = "bordered",
          },
          blink_pairs = true,
          snacks = { enabled = true, indent_scope_color = "pink" },
          which_key = true,
        },
      })

      -- 启用主题
      vim.cmd([[colorscheme catppuccin]])
    end,
  },
}
