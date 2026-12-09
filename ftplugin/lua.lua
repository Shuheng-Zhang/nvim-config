-- ================================
-- LSP 配置(lua)
-- ================================

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { global = { "vim" } },
      workspace = {
        checkThirdParty = false,
      },
    },
  },
})

vim.lsp.enable("lua_ls")
