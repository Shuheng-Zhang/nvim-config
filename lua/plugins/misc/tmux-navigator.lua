-- ==========================================
-- 在 Vim/Neovim 与 Tmux 间窗口切换
--
-- 需要在宿主机上安装 Tmux
-- 插件同时会接管对 Vim/Neovim 的窗口跳转
-- ==========================================

return {
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
      "TmuxNavigatorProcessList",
    },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Window/Tmux Left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Window/Tmux Down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Window/Tmux Up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Window/Tmux Right" },
    },
  },
}
