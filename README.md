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


### 通用功能扩展

方案使用以下插件扩展系统通用功能:

- `better-esc.nvim` : 使用 `jj` 或 `jk` 快捷键快速从 __INSERT__ 模式切换到 __NORMAL__ 模式
- `git 集成` : 整合 `gitsign.nvim` 和 `diffview.nvim` 插件, 提供流畅的 Git 功能交互
- `noice.nivm` : 增强 `命令行交互(cmdline)` 、`补全弹出菜单(popup_menu)` 和 `消息系统(UI Event)` 的 UI 和交互效果
- `oil.nvim` : 提供 VIM-liked 模式的文件管理器
- `snacks.nvim` : 组件化的UI增强功能, 包括但不限于 `输入系统(vim.ui.input/vim.ui.select)` , `通知系统(vim.notify)` , `UI效果` , `文件管理器` 等功能
- `which-key.nvim` : 键位辅助提示


上述插件位于 `lua/plugins/general/*` 目录内.

> 💡 INFO:
>
> 在 Neovim 中, 有多套不同的消息交互机制:
> 
> - 输入系统(Inputs): Neovim 向用户询问并等待用户回答. 常见接口有 `vim.ui.input` , `vim.ui.select` 等 
> - 通知系统(vim.notify): Neovim __主动__ 向用户发送一条消息, 不需要用户回应, 对应接口为 `vim.notify`
> - 事件系统(UI Events): Neovim 将自身发生的 UI 状态变化通知到 UI 组件, 由 UI 组件决定如何显示
>
> 插件 `noice.nvim` 和 `snacks.nvim(Notifier)` 均提供了对 `通知系统(vim.notify)` 的介入, 同时启用两者的功能会导致冲突.
>
> 结合上述对消息系统的划分, 将通知系统的功能交由 `snacks.nvim(Notifier)` , 由 `noice.nvim` 处理 `UI Events` 等其他 `snacks.nvim` 不负责的部分(vim.ui.input, vim.ui.select 等)是社区推荐做法. 
>


### 编辑器功能扩展

方案为以下编辑功能进行了扩展:

- 使用 `todo-comments.nvim` 增强 TODOs(TODO, BUG, FIX, NOTE, TEST, PREF 等) 标识的注释渲染效果; 使用 `ts-comments.nvim` 增强 Neovim 对各种开发语言的注释的解释能力
- 使用 `outline.nvim` 实现代码大纲侧边栏
- 使用 `nvim-treesitter` 扩展 Neovim 集成的 Tree-sitter 功能, `nvim-treesitter` 提供 Parser 和 Query 的管理(自动安装, 更新, 删除等); 使用 `nvim-treesitter-textobjects` 实现增强文本对象处理能力; 使用 `nvim-treesitter-context` 实现增强源码上下文能力
- 使用 `LuaSnip` 实现的代码片段引擎, 允许自定义代码片段
- 使用 `nvim-ufo.nvim` 增强 Neovim 对代码折叠的支持
- 使用 `blink.cmp` 作为自动完成(Auto-Completion) 实现
- 使用 `blink-pairs` 实现自动符号匹配(Auto-Pairs)
- 使用 `flash.nvim` 提供字符级别的快速查找和跳转能力 

> ⚠️ 注意:
>
> 1. `代码折叠` 功能默认使用 __LSP__ 提供能力, 回退使用 Tree-sitter , 为了更好的使用体验, 请务必正确地安装并配置相应的 LSP 服务.
>
> 2. `代码大纲(outline)` 依赖 LSP 解析支持, 请务必正确地安装并配置相应的 LSP 服务. 
>


### 杂项

方案集成以下杂项功能, 按需要选用:

- `vim-tmux-navigator` : 支持在 Vim/Neovim 和 Tmux 的窗口间跳转, 插件同时会接管 Vim/Neovim 的窗口间跳转


