# Neovim 配方

本文档将记录有关对 **Neovim** 的自定义配置的过程, 以作为日后维护时的参考.

基本配置要求:

- `Neovim` 版本为 **0.12** 或以上
- `终端模拟器` 需要支持 **TrueColor** , 例如 **kitty**
- 系统安装了一种 **Nerd Font** , 推荐 **Mono Nerd Font**
- `git`
- `node.js`
- `ripgrep`
- `fzf`
- `C/C++ Compiler` , **GCC** 或 **clang**
- `Rust toolchain`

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

本方案使用 **lazy.nvim** 管理插件.

Neovim 自 `0.12` 版本提供了内置的插件管理 **vim.pack**, 但 `vim.pack` 相较于 `lazy.nvim` 在功能和生态上仍有不足:

- 不支持自动依赖加载
- 不支持懒加载
- 不支持自动检查更新

虽然社区有 **lz.n** 这种专门处理懒加载的插件, 但在易用性上仍不如使用 `lazy.nvim` 方便.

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

- `better-escape.nvim` : 使用 `jj` 或 `jk` 快捷键快速从 **INSERT** 模式切换到 **NORMAL** 模式
- `git 集成` : 整合 `gitsigns.nvim` 和 `diffview.nvim` 插件, 提供流畅的 Git 功能交互
- `noice.nvim` : 增强 `命令行交互(cmdline)` 、`补全弹出菜单(popup_menu)` 和 `消息系统(UI Event)` 的 UI 和交互效果
- `oil.nvim` : 提供 VIM-liked 模式的文件管理器
- `snacks.nvim` : 组件化的UI增强功能, 包括但不限于 `输入系统(vim.ui.input/vim.ui.select)` , `通知系统(vim.notify)` , `UI效果` , `文件管理器` 等功能
- `which-key.nvim` : 键位辅助提示

上述插件位于 `lua/plugins/general/*` 目录内.

> 💡 信息:
>
> 在 Neovim 中, 有多套不同的消息交互机制:
>
> - 输入系统(Inputs): Neovim 向用户询问并等待用户回答. 常见接口有 `vim.ui.input` , `vim.ui.select` 等
> - 通知系统(vim.notify): Neovim **主动** 向用户发送一条消息, 不需要用户回应, 对应接口为 `vim.notify`
> - 事件系统(UI Events): Neovim 将自身发生的 UI 状态变化通知到 UI 组件, 由 UI 组件决定如何显示
>
> 插件 `noice.nvim` 和 `snacks.nvim(Notifier)` 均提供了对 `通知系统(vim.notify)` 的介入, 同时启用两者的功能会导致冲突.
>
> 结合上述对消息系统的划分, 将通知系统的功能交由 `snacks.nvim(Notifier)` ,
> 由 `noice.nvim` 处理 `UI Events` 等其他 `snacks.nvim` 不负责的部分(vim.ui.input, vim.ui.select 等)是社区推荐做法.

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
- 使用 `render-markdown.nvim` 增强 `Markdown` 类型文本内容的渲染显示效果

> ⚠️ 注意:
>
> 1. `代码折叠` 功能默认使用 **LSP** 提供能力, 回退使用 Tree-sitter , 为了更好的使用体验, 请务必正确地安装并配置相应的 LSP 服务.
>
> 2. `代码大纲(outline)` 依赖 LSP 解析支持, 请务必正确地安装并配置相应的 LSP 服务.

相关插件位于 `lua/plugins/editor/*` 目录内.

### 自定义文件类型

方案可以在 `lua/filetype.lua` 配置文件中按需要自定义文件类型.

当前对 `docker-compose.yaml` 定义了一系列对应的文本类型和匹配式, 以使对应的 LSP 能够正常工作.

### LSP 支持

方案集成了LSP相关扩展功能:

- 使用 `mason.nvim` 和 `mason-tool-installer.nvim` 对 `LSP`, `Linter`, `Formatter` 和 `DAP` 进行管理(搜索, 安装, 更新, 卸载等)
- 借助 `nvim-lspconfig` 为主流 LSP 提供开箱即用的默认配置, 并为特定LSP提供特殊配置; 同时配置了LSP相关功能的键位映射
- 通过 `conform.nvim` 实现为不同类型语言提供相应的格式化支持
- 使用 `nvim-lint` 实现为不同语言指定代码检查器的相关配置
- 安装 `lazydev.nvim`, 向 LSP(lua) 注入 Neovim 配置对象的索引
- 安装 `trouble.nvim`, 提供更友好的诊断信息(Diagnostic)交互

相关插件位于 `lua/plugins/lsp/*` 目录内.

> 💡 信息:
>
> 通过 `mason` 安装了 LSP Server 后, 请创建 `ftplugin/<lang>.lua` 配置文件.
>
> 请配置文件中调用 `vim.lsp.enable("<lsp_name>")` 激活相应的 LSP. Neovim 会在识别文件类型后自动运行匹配的 LSP 并执行 `LspAttach` .

### DAP 调试

方案集成了 DAP 相关扩展功能:

- `nvim-dap` : DAP 客户端, 负责 `调试会话`, `断点`, `单步执行` 等
- `nvim-dap-ui` : 调试界面, 显示 `变量`, `调用栈`, `断点列表`, `REPL(Read-Eval-Print Loop)`
- `nvim-dap-virtual-text` : 在代码编辑区域内联显示变量值

> ⚠️ 注意:
>
> `nvim-dap` 只是调试协议客户端, 不包含调试器. 每种语言还需要安装对应的 Debug Adapter，并配置启动或附加调试的参数.

> 💡 信息:
>
> **DAP(Debug Adapter Protocol)**: 调试适配器协议, 它是允许编辑器 或 IDE 与各种调试器之间通过统一标准通信的协议.

> 💡 信息:
>
> **REPL(Read-Eval-Print)**: 读取-求值-输出循环, 是一种允许使用者输入一行代码、立刻看到执行结果的交互式编程环境.

### 杂项

方案集成以下杂项功能, 按需要选用:

- `vim-tmux-navigator` : 支持在 Vim/Neovim 和 Tmux 的窗口间跳转, 插件同时会接管 Vim/Neovim 的窗口间跳转
