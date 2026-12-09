-- ================================
-- lazy.nvim 插件管理器
-- ================================

-- 安装 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- 配置 lazy 插件管理器
require("lazy").setup({
  spec = {
    -- 在此处加入需要引入的插件目录
    -- eg. { import = "plugins.ui" }

    -- UI相关插件
    { import = "plugins.ui" },
    { import = "plugins.general" },
    { import = "plugins.editor" },
    { import = "plugins.lsp" },
    { import = "plugins.lang_spec" },
    { import = "plugins.debug" },
    { import = "plugins.misc" },
  },
  ui = {
    border = "rounded",
    backdrop = 0,
    install = { colorscheme = { "catppuccin" } },
  },
  -- 配置自动检查插件更新
  checker = { enabled = false },
  -- 配置事件通知
  notify = false,
})
