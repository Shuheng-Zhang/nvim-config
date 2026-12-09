-- ==========================================
-- 语言特化插件(Rust)
--
-- 需要预先配置好自动补全和LspAttach键位
-- ==========================================

return {
  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      popup = {
        border = "rounded",
      },
      lsp = { enabled = true, actions = true, completion = true, hover = true, name = "crates" },
    },
    config = function(_, opts)
      require("crates").setup(opts)
    end,
  },
  {
    "mrcjkb/rustaceanvim",
    version = "^9", -- Recommended
    lazy = false, -- This plugin is already lazy
  },
}
