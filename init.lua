-- ---------- 版本检查 ----------

if vim.fn.has("nvim-0.12") == 0 then
  vim.notify(
    ("Neovim 0.12+ required, got %s. Config not loaded."):format(vim.version().major .. "." .. vim.version().minor),
    vim.log.levels.ERROR
  )
  return
end

-- ---------- 全局配置 ----------

require("options")
require("filetype")
require("autocmds")
require("keymap")

-- ---------- 插件管理器 ----------

require("lazy_setup")
