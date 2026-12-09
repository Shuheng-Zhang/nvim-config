-- ================================
-- 全局自动命令
-- ================================

-- ---------- 高亮复制 ----------

-- 高亮正被复制的文本行
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("nvim-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- ---------- 换行 ----------

local wrap_group = vim.api.nvim_create_augroup("wrap-by-mode", { clear = true })
-- 在 Insert 模式下自动关闭软换行
vim.api.nvim_create_autocmd("InsertEnter", {
  group = wrap_group,
  desc = "Auto disable wrapText in INSERT mode",
  callback = function()
    if vim.bo.buftype == "" then
      vim.opt_local.wrap = false
    end
  end,
})
-- 在 Normal 模式下启用软换行
vim.api.nvim_create_autocmd("InsertLeave", {
  group = wrap_group,
  desc = "Auto enable wrapText in NORMAL mode",
  callback = function()
    if vim.bo.buftype == "" then
      vim.opt_local.wrap = true
    end
  end,
})

---------- Inlay Hints ----------

-- 自动切换 Inlay hints 显示隐藏
local inlay_by_mode = vim.api.nvim_create_augroup("inlay-by-mode", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
  group = inlay_by_mode,
  callback = function()
    vim.lsp.inlay_hint.enable(false, { bufnr = 0 })
  end,
  desc = "Hide inlay hints in Insert mode",
})
vim.api.nvim_create_autocmd("InsertLeave", {
  group = inlay_by_mode,
  callback = function()
    if vim.g.inlay_hints == true then
      vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
    end
  end,
  desc = "Show inlay hints in Insert mode",
})

---------- autoread ----------

-- 启用自动 checktime, 使 autoread 生效
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("auto-checktime", { clear = true }),
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

---------- Help Info ----------

-- 在右侧拆分新窗口显示帮助信息
vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  command = "wincmd L",
})

---------- Folds ----------

-- 创建折叠视图状态存储目录
local view_dir = vim.fn.stdpath("state") .. "/view"
if vim.fn.isdirectory(view_dir) == 0 then
  vim.fn.mkdir(view_dir, "p")
end

local view_agroup = vim.api.nvim_create_augroup("presistent-views", { clear = true })

-- 自动命令, 当 Buffer 关闭时保存折叠视图
vim.api.nvim_create_autocmd("BufWinLeave", {
  group = view_agroup,
  pattern = "*",
  callback = function()
    -- ignore buffer buffers  of these types
    local buftype = vim.bo.buftype
    if buftype == "terminal" or buftype == "prompt" or buftype == "nofile" then
      return
    end

    -- save views
    vim.cmd("silent! mkview")
  end,
})

-- 自动命令, 当 Buffer 加载时自动恢复折叠
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = view_agroup,
  pattern = "*",
  callback = function()
    -- ignore buffer buffers  of these types
    local buftype = vim.bo.buftype
    if buftype == "terminal" or buftype == "prompt" or buftype == "nofile" then
      return
    end

    -- load views
    vim.cmd("silent! loadview")
  end,
})

-- 自动清理 30 日无更新的视图文件
vim.schedule(function()
  local cutoff = os.time() - 30 * 86400
  for _, f in ipairs(vim.fn.glob(view_dir .. "/*", true, true)) do
    local mtime = vim.fn.getftime(f)
    if mtime > 0 and mtime < cutoff then
      vim.uv.fs_unlink(f)
    end
  end
end)

---------- Buffer ----------

-- 自动清理 "未命名[No Name]" Buffer
vim.api.nvim_create_autocmd("BufHidden", {
  group = vim.api.nvim_create_augroup("wipe-empty-unnamed", { clear = true }),
  callback = function(event)
    local b = event.buf
    if vim.api.nvim_buf_get_name(b) ~= "" or vim.bo[b].modified or vim.bo[b].buftype ~= "" then
      return
    end
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(b) and #vim.fn.win_findbuf(b) == 0 then
        pcall(vim.api.nvim_buf_delete, b, { force = true }) -- 等价 bwipeout
      end
    end)
  end,
})
