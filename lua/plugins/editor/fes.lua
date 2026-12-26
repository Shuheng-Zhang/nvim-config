-- ================================
-- 文件编码选择器
--
-- 使用 Neovim 原生UI
-- 支持文件重载和编码转换
-- ================================

return {
  {
    "Shuheng-Zhang/fes.nvim",
    cmd = { "FileEncodingSelectorReload", "FileEncodingSelectorConvert" },
    opts = {},
    keys = {
      { "<leader>r", "<CMD>FileEncodingSelectorReload<CR>", desc = "Reload with encoding" },
      { "<leader>R", "<CMD>FileEncodingSelectorConvert<CR>", desc = "Convert with encoding" },
    },
    init = function()
      -- 注册键位扩展信息到 which-key
      local ok, wk = pcall(require, "which-key")
      if ok then
        wk.add({
          {
            "<leader>r",
            icon = {
              icon = " ",
            },
          },
          {
            "<leader>R",
            icon = {
              icon = " ",
            },
          },
        })
      end
    end,
  },
}
