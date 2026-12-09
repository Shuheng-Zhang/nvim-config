-- ================================
-- 全局键位配置
-- ================================

local keymap = vim.keymap

-- ---------- 配置全局 LEADER 键 ----------

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ---------- 移除预设键位绑定 ----------

local unbind_default_keymaps = {
  { "n", "grn" }, -- Rename
  { { "n", "x" }, "gra" }, -- Code Actions
  { "n", "grx" }, -- Run CodeLens
  { "n", "grr" }, -- References
  { "n", "gri" }, -- Implementations
  { "n", "grt" }, -- Type Definitions
  { "n", "gO" }, -- Document Symbols
  { { "i", "s" }, "<C-S>" }, -- Signature Help
}

for _, unbind in ipairs(unbind_default_keymaps) do
  pcall(keymap.del, unbind[1], unbind[2])
end

-- ---------- 配置全局键位 ----------

keymap.set("n", "<leader>bv", "<cmd>vsplit<cr>", { desc = "[B]uffer vertical split" })
keymap.set("n", "<leader>bs", "<cmd>split<cr>", { desc = "[B]uffer horizontal split" })

keymap.set("n", "<leader>q", "<cmd>confirm q<cr>", { desc = "Close window" })
keymap.set("n", "<leader>Q", "<cmd>confirm qall<cr>", { desc = "Close all windows" })

keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

keymap.set("n", "<leader>n", "<cmd>enew<cr>", { desc = "New file" })

keymap.set("n", "<leader>uh", function()
  vim.g.inlay_hints = not vim.g.inlay_hints

  -- 无 filter = 立即作用于所有已 attach 的 buffer
  vim.lsp.inlay_hint.enable(vim.g.inlay_hints and vim.fn.mode() ~= "i")

  vim.notify(("Inlay hints: %s"):format(vim.g.inlay_hints and "on" or "off"))
end, { desc = "Toggle Inlay Hints" })

keymap.set("n", "<leader>ul", function()
  vim.opt.list = not vim.opt.list:get()
  vim.notify("listchars: " .. (vim.opt.list:get() and "on" or "off"))
end, { desc = "Toggle whitespace chars" })

-- ---------- 键位分组 ----------

local M = {}

M.key_groups = {
  { "<leader>b", group = "[B]uffer", icon = " " },
  { "<leader>d", group = "[D]ebug", icon = " " },
  { "<leader>f", group = "[F]inder", icon = " " },
  { "<leader>g", group = "[G]it", icon = " " },
  { "<leader>l", group = "[L]anguage Supports", icon = "󱐋 " },
  { "<leader>t", group = "[T]erminal", icon = " " },
  { "<leader>u", group = "[U]I", icon = " " },
  { "<leader>x", group = "[X]Trouble", icon = "󰯪 " },
}

return M
