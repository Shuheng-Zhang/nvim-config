-- ================================
-- 代码检查
--
-- 适用于 Neovim 的异步代码检查扩展
-- 作为 LSP 的补充
--
-- 可以为不同类型语言配置对应的
-- 代码检查工具
-- ================================

return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      linters_by_ft = {
        markdown = { "markdownlint-cli2" },
        dockerfile = { "hadolint" },
        yaml = { "yamllint" },
        sh = { "shellcheck" },
        ["yaml.docker-compose"] = { "yamllint" },
        -- lua = { "luacheck" },
      },
    },
    config = function(_, opts)
      local lint = require("lint")
      lint.linters_by_ft = opts.linters_by_ft or {}

      -- 触发时机:保存后 + 打开后(起步推荐;InsertLeave 更实时但更高频,按需追加)
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
        group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
        callback = function(ev)
          -- 大文件防护:当前版本 linter 定义无 condition 字段,只能在这里拦
          if vim.api.nvim_buf_line_count(ev.buf) > 5000 then
            return
          end
          -- 不带参数:按当前 buffer 的 filetype 解析 linters_by_ft
          lint.try_lint()
        end,
      })

      -- 手动触发命令(可省)
      vim.api.nvim_create_user_command("NvimLint", function()
        lint.try_lint()
      end, { desc = "Run linters for current buffer" })
    end,
  },
}
