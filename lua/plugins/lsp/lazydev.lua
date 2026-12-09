-- ================================
-- LSP(lua) Neovim 配置对象扩展
--
-- 提供对 Neovim 配置对象的
-- LSP 索引
--
-- 此项需要 LSP 服务支持
-- ================================

return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
}
