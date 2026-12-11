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

local function get_view_window(buf)
  if vim.bo[buf].buftype ~= "" or vim.api.nvim_buf_get_name(buf) == "" then
    return
  end

  local win = vim.api.nvim_get_current_win()
  if vim.api.nvim_win_get_buf(win) ~= buf then
    win = vim.fn.win_findbuf(buf)[1]
  end
  if not win or not vim.api.nvim_win_is_valid(win) then
    return
  end

  local wo = vim.wo[win][0]
  if wo.diff or wo.foldmethod == "diff" then
    return
  end

  local diffview = package.loaded["diffview.lib"]
  if diffview and diffview.tabpage_to_view(vim.api.nvim_win_get_tabpage(win)) then
    return
  end

  return win
end

local fold_options = {
  "foldexpr",
  "foldmarker",
  "foldignore",
  "foldminlines",
  "foldnestmax",
  "foldmethod",
  "foldlevel",
  "foldenable",
}

-- 自动命令, 自动保存或恢复折叠视图
vim.api.nvim_create_autocmd({ "BufWinEnter", "BufWinLeave" }, {
  group = view_agroup,
  desc = "Save and restore view of ordinary file windows",
  callback = function(ev)
    local win = get_view_window(ev.buf)
    if not win then
      return
    end

    vim.api.nvim_win_call(win, function()
      if ev.event == "BufWinLeave" then
        vim.cmd("silent! mkview")
        return
      end

      local wo = vim.wo[win][0]
      local original = {}
      for _, option in ipairs(fold_options) do
        original[option] = wo[option]
      end

      vim.cmd("silent! loadview")

      if wo.foldmethod == "diff" then
        for _, option in ipairs(fold_options) do
          wo[option] = original[option]
        end
      end

      local ft = vim.bo[ev.buf].filetype
      if (ft == "markdown" or ft == "markdown.mdx") and wo.foldlevel == 0 then
        wo.foldlevel = 99
      end
    end)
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

--- 检查是否为未命名的空Buffer
local function is_empty_unnamed_buffer(buf)
  if not vim.api.nvim_buf_is_loaded(buf) then
    return false
  end

  local bo = vim.bo[buf]
  return bo.buftype == ""
    and not bo.modified
    and vim.api.nvim_buf_get_name(buf) == ""
    and vim.api.nvim_buf_line_count(buf) == 1
    and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
end

-- 自动清理已经隐藏的空白未命名普通缓冲区
vim.api.nvim_create_autocmd("BufHidden", {
  group = vim.api.nvim_create_augroup("wipe-empty-unnamed", { clear = true }),
  desc = "Wipe empty unnamed buffer after they are hidden",
  callback = function(event)
    local b = event.buf

    if not is_empty_unnamed_buffer(b) then
      return
    end

    -- 等待 BufHidden 完成，再按执行时的状态判断缓冲区是否仍可删除
    vim.schedule(function()
      if not is_empty_unnamed_buffer(b) or #vim.fn.win_findbuf(b) > 0 then
        return
      end

      -- 不强制删除 buffer, 保留对未保存修改内容的保护,
      -- 删除失败时保留 buffer
      pcall(vim.api.nvim_buf_delete, b, { force = false })
    end)
  end,
})
