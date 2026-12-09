-- ================================
-- 全局配置
-- ================================

local opt = vim.opt

-- 启用新版UI
-- WARN: vim.opt.cmdheight=0 在 ui_2 下无效, 无法完全隐藏输入栏
--
-- require("vim._core.ui2").enable({})

-- 声明终端已安装 Nerd Font, 允许插件使用图标字符
vim.g.have_nerd_font = true

-- 启用终端 24-bit 真彩色
opt.termguicolors = true

-- 高亮当前行
opt.cursorline = true

-- 使用按词折行
opt.linebreak = true

-- Visual Block 模式可越过行尾
opt.virtualedit = "block"

-- 显示左侧状态列
opt.signcolumn = "yes"

-- 显示行号
opt.number = true
-- 显示相对行号
opt.relativenumber = true

-- 空白字符可视化
opt.list = false
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }

-- 配置 EOB(End of Buffer) 标记
-- 该标记用于文件结束位置后的空白行
opt.fillchars:append({ eob = " " })

-- 默认缩进
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.shiftround = true
opt.autoindent = true
opt.smartindent = true

-- 搜索
opt.smartcase = true
opt.ignorecase = true
opt.hlsearch = false

-- 统一窗体边框
opt.winborder = "rounded"

-- 分屏窗口
opt.splitright = true
opt.splitbelow = true

-- 分屏时保持视口稳定(滚动不跳动)
opt.splitkeep = "screen"

-- 启用平滑滚动
opt.smoothscroll = true

-- 光标上下方始终保留的屏幕行数,
-- 避免光标紧贴屏幕顶部/底部
opt.scrolloff = 8

-- 启用命令行补全菜单 (wildmenu),
-- 补全时在命令行上方显示候选项
opt.wildmenu = true

-- 命令行补全改用弹窗(0.12 原生, 比 wildmenu 现代)
opt.wildoptions = "pum"

-- 配置替换命令(:s)实时预览, 在当前buffer中展示替换,
-- 同时在额外的窗口中实时显示所有匹配项目的替换结果
opt.inccommand = "split"

-- 文件系统配置
opt.swapfile = false -- 停用临时文件提升文件加载性能, 但会丧失崩溃恢复能力
opt.backup = false -- 停用备份文件
opt.undofile = true -- 启用持久化撤销

-- 空闲多少毫秒后触发 CursorHold 等事件 (影响诊断、高亮刷新)
opt.updatetime = 200

-- 等待映射按键序列完成的超时时间 (毫秒)
opt.timeoutlen = 300

-- 文件被外部程序修改后自动重新读取
opt.autoread = true

-- 启用鼠标(无害且偶尔救命: 滚动/点击分屏)
opt.mouse = "a"

-- 执行会丢弃未保存修改的操作 (如退出/放弃 Buffer) 时弹出确认提示, 而非直接报错
opt.confirm = true

-- 启用 Inlay hints 支持
vim.g.inlay_hints = true

-- 默认寄存器与系统剪贴板同步, 可直接与外部程序复制粘贴
vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

-- 配置折叠视图
-- 折叠视图存储折叠,光标和目录
opt.viewoptions = { "folds", "cursor", "curdir" }

-- 会话持久化内容(LazyVim 同款 + folds)
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }

-- 全局诊断(Diagnostic)配置
local diagnostic_icons = {
  ERROR = "󰅚 ",
  WARN = "󰀪 ",
  INFO = "󰋽 ",
  HINT = "󰌶 ",
}
vim.diagnostic.config({
  severity_sort = true,
  float = { border = "rounded", source = "if_many" },
  -- underline = { severity = vim.diagnostic.severity.ERROR },
  signs = vim.g.have_nerd_font and {
    text = {
      [vim.diagnostic.severity.ERROR] = diagnostic_icons.ERROR,
      [vim.diagnostic.severity.WARN] = diagnostic_icons.WARN,
      [vim.diagnostic.severity.INFO] = diagnostic_icons.INFO,
      [vim.diagnostic.severity.HINT] = diagnostic_icons.HINT,
    },
  } or {},
  virtual_text = {
    source = "if_many",
    severity = { min = vim.diagnostic.severity.ERROR },
    spacing = 2,
  },
})

-- 将 Mason 加入 Neovim 环境变量
-- local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
-- if not vim.tbl_contains(vim.split(vim.env.PATH or "", ":"), mason_bin) then
-- 	vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
-- end
