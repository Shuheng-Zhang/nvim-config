-- ================================
-- 独立UI增强组件集合:
--
-- 系统通知(Notifier -> vim.notify)
-- 输入(Input -> vim.ui.input)
-- 选择器(Selector -> vim.ui.select)
-- Dashboard
-- 终端(Terminal, vim.terminal)
-- 文件浏览(Explorer -> :Ntree)
-- ================================

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      -- ---------- 文件系统 ----------
      bigfile = { enabled = true }, -- 大文件处理, 如停用 LSP 支持等
      quickfile = { enabled = true }, -- 快速文件渲染

      -- ---------- 界面功能 ----------
      animate = { enabled = true }, -- 显示动画效果
      dashboard = { enabled = true }, -- 显示 Dashboard
      explorer = { enabled = true }, -- 文件浏览器
      input = { enabled = true }, -- 接管并美化 vim.ui.input
      indent = { -- 显示缩进参考线与作用域
        scope = {
          underline = true,
        },
      },
      lazygit = { enabled = true }, -- LazyGit, 需要在宿主机安装 LazyGit
      notifier = { enabled = true }, -- 接管并美化 vim.notify
      picker = { enabled = true }, -- 智能选择器
      terminal = { enabled = true }, -- 终端面板

      -- ---------- 编辑器增强 ----------
      dim = { enabled = true }, -- 高对比度作用域
      image = { enabled = true }, -- 启用图片显示支持, 需要终端支持, 如 Kitty, Ghostty, tmux 结合 allow-passthrough=on 等
      scroll = { enabled = true }, -- 平滑滚动
      scope = { enabled = true }, -- 基于 TreeSitter 或缩进的作用域检测
      statuscolumn = { -- 更好的状态列
        enabled = true,
        folds = { open = true },
      },
      words = { enabled = true }, -- 自动显示 LSP 引用, 快速跳转
    },
    keys = {
      -- Explorer
      {
        "<leader>e",
        function()
          Snacks.explorer()
        end,
        desc = "File Explorer",
      },
      -- Lazygit
      {
        "<leader>tg",
        function()
          Snacks.lazygit()
        end,
        desc = "LazyGit",
      },
      -- Terminal
      {
        "<leader>tt",
        function()
          Snacks.terminal.toggle()
        end,
        desc = "Terminal",
      },
      -- Finder
      {
        "<leader>ff",
        function()
          Snacks.picker.files()
        end,
        desc = "Find Files",
      },
      {
        "<leader>fF",
        function()
          Snacks.picker.grep()
        end,
        desc = "Live Grep",
      },
      {
        "<leader>fb",
        function()
          Snacks.picker.buffers()
        end,
        desc = "Find Buffers",
      },
      {
        "<leader>fr",
        function()
          Snacks.picker.recent({ filter = { cwd = true } })
        end,
        desc = "Find Recent Files",
      },
      {
        "<leader><leader>",
        function()
          local uv = vim.uv or vim.loop
          local util = Snacks.picker.util
          local unique_file = require("snacks.picker.transform").unique_file

          Snacks.picker.smart({
            filter = {
              -- 只显示当前项目根目录下的内容
              cwd = true,
            },
            transform = function(item, ctx)
              -- 过滤目录
              -- item 的值是一个路径,
              -- 需要额外的处理后再进行条件判断
              local path = util.path(item)
              local stat = path and uv.fs_stat(path)
              if item.dir or (stat and stat.type == "directory") then
                return false
              end

              -- 使用内置去重过滤
              return unique_file(item, ctx)
            end,
          })
        end,
        desc = "Smart Finder",
      },
      {
        "<leader>fw",
        function()
          Snacks.picker.grep_word()
        end,
        desc = "Find by selected words",
        mode = { "n", "x" },
      },
      {
        "<leader>fp",
        function()
          Snacks.picker.projects()
        end,
        desc = "Projects",
      },
      {
        "<leader>fh",
        function()
          Snacks.picker.help()
        end,
        desc = "Help Pages",
      },
      {
        "<leader>fk",
        function()
          Snacks.picker.keymaps()
        end,
        desc = "Keymaps",
      },
      {
        "<leader>fc",
        function()
          Snacks.picker.commands()
        end,
        desc = "Commands",
      },
      {
        "<leader>fm",
        function()
          Snacks.picker.marks()
        end,
        desc = "Marks",
      },
      {
        "<leader>fl",
        function()
          Snacks.picker.lines()
        end,
        desc = "Jump to Line (buffer)",
      },
      {
        "<leader>fj",
        function()
          Snacks.picker.jumps()
        end,
        desc = "Jumplist",
      },
      {
        "<leader>fa",
        function()
          Snacks.picker.autocmds()
        end,
        desc = "Find Autocmds",
      },
      -- Buffer
      {
        "<leader>bc",
        function()
          Snacks.bufdelete.other()
        end,
        desc = "Close all buffers except the current one",
      },
      {
        "<leader>bC",
        function()
          Snacks.bufdelete.all()
        end,
        desc = "Close all buffers",
      },
      {
        "<leader>bx",
        function()
          local bufnr = vim.api.nvim_get_current_buf()
          local wins_showing = vim.fn.win_findbuf(bufnr)
          local is_last_window = #vim.api.nvim_list_wins() == 1

          -- 未保存保护由 snacks 内建:弹 Save/No/Cancel,选 Cancel 则不删
          Snacks.bufdelete()
          -- 关窗三条件:buffer 确实被删了(当前窗口已切走)、
          -- 删前只显示在这一个窗口、且不是 Neovim 最后一窗
          if vim.api.nvim_get_current_buf() ~= bufnr and #wins_showing <= 1 and not is_last_window then
            vim.cmd("silent! close")
          end
        end,
        desc = "Close buffer",
      },
      -- snacks.words
      {
        "]w",
        function()
          Snacks.words.jump(1, true)
        end,
        desc = "Next Reference(word)",
      },
      {
        "[w",
        function()
          Snacks.words.jump(-1, true)
        end,
        desc = "Previous Reference(word)",
      },
    },
  },
}
