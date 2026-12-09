-- ================================
-- 使用 Lua 实现的代码片段引擎
--
-- 宿主系统需要安装 make
-- ================================

return {
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    build = "make install_jsregexp",
    event = { "InsertEnter" },
    config = function()
      -- 加载 friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()
      -- 加载位于 snippets 目录下的自定义代码片段
      require("luasnip.loaders.from_lua").lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })
    end,
  },
}
