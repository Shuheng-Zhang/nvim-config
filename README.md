# Neovim 配方

本文档将记录有关对 __Neovim__ 的自定义配置的过程, 以作为日后维护时的参考.

基本配置要求:

- `Neovim` 版本为 __0.12__ 或以上
- `终端模拟器` 需要支持 __TrueColor__ , 例如 __kitty__
- 系统安装了一种 __Nerd Font__ , 推荐 __Mono Nerd Font__
- `git`
- `node.js`
- `ripgrep`
- `fzf`
- `C/C++ Compiler` , __GCC__ 或 __clang__


## 全局设定

针对系统的全局性的一般设定:

- 显示行号
- 启用真彩(True Color) 显示
- 启用智能缩进, 使用空格替代 Tab 缩进
- 启用 undo 历史
- 启用剪贴板支持
- 启用智能搜索: 忽略大小写, 智能大小写关联, 关闭搜索高亮
- 启用自动折行: 按词折行
- 显示左侧状态列
- 配置分屏窗口方式
- 配置文件系统
- …


全局配置位于 `lua/options.lua` .


## 全局键位

针对系统的全局键位进行配置:

- 移除预设的部分 LSP 键位
- 添加 `窗口拆分` , `文件写入(保存)` , `打开新Buffer`, `显示或隐藏Inlay Hints 提示` 和 `显示或隐藏空白字符` 等功能的键位映射
- 自定义键位分组


全局配置位于 `lua/keymap.lua` .


## 全局自动命令

为系统添加自动命令, 自动处理事务:

- 高亮提示复制文本行
- 自动在 Insert / Normal 模式中切换换行
- 自动在 Insert 模式中隐藏 Inlay Hints
- 自动处理文件中折叠文本的状态
- 移除 "No Name" buffer
- 使用独立窗口显示帮助信息(Help Info)
- 配置 `autoread`


全局配置位于 `lua/autocmds.lua`


## 插件管理器

本方案使用 __lazy.nvim__ 管理插件.

Neovim 自 `0.12` 版本提供了内置的插件管理 __vim.pack__, 但 `vim.pack` 相较于 `lazy.nvim` 在功能和生态上仍有不足:

- 不支持自动依赖加载
- 不支持懒加载
- 不支持自动更新


虽然社区有 __lz.n__ 这种专门处理懒加载的插件, 但在易用性上仍不如使用 `lazy.nvim` 方便.

配置文件位于 `lua/lazy_setup.lua`


### 界面扩展插件

方案使用以下插件以提升系统界面交互效果:

- `catppuccin/nvim` : 全局 Catppuccin Mocha 配色主题
- `bufferline.nvim` : Buffer 标签栏
- `lualine.nvim` : 底部状态栏
- `dropbar.nvim` : 与 IDE 同款的面包屑(breadcrumbs)导航栏


上述插件位于 `lua/plugins/ui/*` 目录内.
