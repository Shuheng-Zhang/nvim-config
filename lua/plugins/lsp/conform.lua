-- ================================
-- 轻量化的格式化扩展
--
-- 允许为不同语言配置对应的格式化
-- 实现方案
-- ================================

return {
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    opts = {
      -- 保存文件时执行格式化
      format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 3000,
        lsp_format = "fallback",
      },
      -- 指定不同类型文件的格式化方案
      -- 必须先安装好格式化工具
      formatters_by_ft = {
        -- go = { "goimports", lsp_format = "last" },
        lua = { "stylua" },
        markdown = { "prettierd" },
        dockerfile = { "dockerfmt" },
        sh = { "shfmt" },
      },
    },
  },
}
