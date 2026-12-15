# Neovim 配置

这是一套使用 Lua 编写的 Neovim 配置，提供文件搜索、Git 集成、代码补全、折叠、格式化和调试功能。插件由 `lazy.nvim` 管理。

## 环境要求

| 用途               | 要求                                                                                                                               |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------------- |
| 编辑器             | Neovim 0.13 。`init.lua` 会检查版本。                                                                                              |
| 终端显示           | 支持 24 位真彩色（True Color）的终端模拟器，例如 kitty。为正确显示图标，请在终端中选用 Nerd Font，推荐 Mono 变体。                 |
| 插件安装           | Git 2.19 或更高版本。首次安装需要访问 GitHub 和相关工具的下载源。                                                                  |
| Tree-sitter 解析器 | `tree-sitter` CLI 0.26.1 或更高版本、`tar`、`curl` 和 C 编译器，如 GCC 或 Clang。请通过系统包管理器安装 CLI。                      |
| 插件构建           | Rust 工具链（含 `cargo`）用于构建 `blink.cmp` 和 `blink.pairs` 的原生模块。`make` 和 C 编译器用于构建 LuaSnip 的 `jsregexp` 扩展。 |
| 语言工具           | 通过 Mason 安装本仓库预设的工具时，部分软件包需要 Node.js（含 `npm`）、Python 3 或 Go。可运行 `:checkhealth mason` 检查环境。      |
| 按功能安装         | 实时全文搜索使用 ripgrep（`rg`）。浮动 Git 界面使用 Lazygit（`lazygit`）。跨窗格导航使用 tmux。                                    |

## 启动与插件管理

将仓库放到 Neovim 的配置目录。可通过 `:echo stdpath('config')` 查看该路径。

启动 `nvim` 后，如果本地还没有 `lazy.nvim`，配置会先安装它，再由它安装缺失的插件。`lazy-lock.json` 记录插件版本，可用 `:Lazy restore` 恢复锁定的版本。配置关闭了自动检查更新，可在 `:Lazy` 中手动管理插件。

Mason 在 Neovim 启动时检查并安装预设的语言工具。运行 `:Mason` 可查看安装状态。

## 目录结构

| 路径                                       | 用途                                                                |
| ------------------------------------------ | ------------------------------------------------------------------- |
| [`init.lua`](init.lua)                     | 检查 Neovim 版本，加载全局配置和插件管理器                          |
| [`lua/options.lua`](lua/options.lua)       | 编辑器选项、剪贴板和诊断显示                                        |
| [`lua/keymap.lua`](lua/keymap.lua)         | 全局键位和 `which-key.nvim` 键位分组                                |
| [`lua/autocmds.lua`](lua/autocmds.lua)     | 复制高亮、模式切换、文件重读、视图保存和缓冲区清理                  |
| [`lua/filetype.lua`](lua/filetype.lua)     | Docker Compose 文件类型识别                                         |
| [`lua/lazy_setup.lua`](lua/lazy_setup.lua) | 安装并配置 `lazy.nvim`，导入各组插件                                |
| [`lua/plugins/`](lua/plugins/)             | 按界面、通用功能、编辑、LSP、语言扩展、调试和其他集成组织的插件配置 |
| [`ftplugin/`](ftplugin/)                   | 按文件类型应用的选项及语言服务器配置                                |
| [`lazy-lock.json`](lazy-lock.json)         | 插件版本锁定文件                                                    |

## 编辑器行为

- 显示绝对行号、相对行号和左侧标记列。默认使用两个空格缩进，启用自动缩进和智能缩进。
- 搜索默认忽略大小写。搜索词包含大写字母时区分大小写。关闭搜索结果的持续高亮。
- 默认向右垂直分屏、向下水平分屏。普通缓冲区进入插入模式时关闭软折行，离开时恢复按词软折行。
- 启用持久化撤销和系统剪贴板，关闭交换文件和备份文件。通过 `checktime` 检查外部修改，配合 `autoread` 重读本地没有未保存修改的文件。
- 复制时短暂高亮被复制的文本。插入模式下隐藏当前缓冲区的 LSP 内嵌提示（inlay hints），离开插入模式时按全局开关恢复。帮助窗口显示在右侧。
- 为普通文件保存和恢复视图，包括折叠状态和光标位置。视图逻辑会跳过差异比较窗口。
- 自动清理已隐藏、无内容且未修改的普通未命名缓冲区。清理前会重新检查缓冲区状态。

## 常用键位

`<leader>` 和 `<localleader>` 均为空格键。以下映射在普通模式下使用，更多键位可通过 `which-key.nvim` 查看。

| 键位                       | 操作                                        |
| -------------------------- | ------------------------------------------- |
| `<leader>w`、`<leader>n`   | 保存当前文件、新建未命名缓冲区              |
| `<leader>bv`、`<leader>bs` | 垂直分屏、水平分屏                          |
| `<leader>q`、`<leader>Q`   | 关闭当前窗口、退出 Neovim                   |
| `<leader>uh`、`<leader>ul` | 切换 LSP 内嵌提示、切换空白字符显示         |
| `<leader>ff`、`<leader>fF` | 搜索文件、实时全文搜索                      |
| `<leader>e`、`<leader>o`   | 打开 Snacks 文件浏览器、打开 Oil 文件管理器 |
| `<leader>gh`、`<leader>gf` | 查看 Git 差异、查看当前文件的 Git 历史      |
| `<leader>lo`               | 切换代码大纲                                |

配置移除了部分 Neovim 默认的 LSP 键位。自定义 LSP 键位在客户端附加时注册到当前缓冲区，在最后一个客户端分离时移除。

## 插件与功能

### 界面与通用工具

界面配置位于 [`lua/plugins/ui/`](lua/plugins/ui/)，提供 Catppuccin Mocha 配色、`bufferline.nvim` 缓冲区标签栏、`lualine.nvim` 状态栏和 `dropbar.nvim` 面包屑导航。

通用工具配置位于 [`lua/plugins/general/`](lua/plugins/general/)。

- `better-escape.nvim` 支持在插入模式下用 `jj` 或 `jk` 返回普通模式。
- `gitsigns.nvim` 在缓冲区中标记 Git 改动。`diffview.nvim` 用于查看差异和文件历史。
- `noice.nvim` 负责命令行、补全弹出菜单和 Neovim 消息的呈现。`snacks.nvim` 负责 `vim.notify`、`vim.ui.input` 和 `vim.ui.select`。LSP 函数签名由 `blink.cmp` 显示。
- `snacks.nvim` 还提供文件浏览器、搜索选择器、终端和 Lazygit 集成。`oil.nvim` 可像编辑普通缓冲区一样管理目录条目。
- `which-key.nvim` 显示键位分组和可用操作。

### 编辑、解析与折叠

编辑功能配置位于 [`lua/plugins/editor/`](lua/plugins/editor/)。

- `todo-comments.nvim` 高亮 `TODO`、`FIX`、`NOTE` 等标记。`ts-comments.nvim` 根据 Tree-sitter 的语言上下文调整注释行为。
- `nvim-treesitter` 安装和更新 Tree-sitter 解析器及查询规则。`nvim-treesitter-textobjects` 提供函数和类等文本对象，`nvim-treesitter-context` 显示当前代码的上层上下文。
- `blink.cmp` 提供自动补全，LuaSnip 和 `friendly-snippets` 提供代码片段，`blink.pairs` 提供符号配对。
- `flash.nvim` 提供快速搜索与跳转，`render-markdown.nvim` 增强 Markdown 渲染。
- `outline.nvim` 优先使用 LSP 文档符号生成代码大纲，也能使用内置的 Markdown 提供器。

`nvim-ufo` 管理折叠。对普通文件依次使用 LSP、Tree-sitter 和缩进。Markdown 和 MDX 优先使用 Tree-sitter，再回退到缩进。在 `nvim-ufo` 已附加的缓冲区中，可用 `:RefreshFold` 请求刷新。`zR` 展开全部折叠，`zM` 关闭全部折叠，`zP` 预览光标下的折叠内容。

### 文件类型与语言支持

[`lua/filetype.lua`](lua/filetype.lua) 将匹配的 `compose.yaml`、`docker-compose.yml`、覆盖文件和带环境后缀的变体识别为 `yaml.docker-compose`。Docker Compose 和 Dockerfile 使用 Docker Language Server，普通 YAML 使用 YAML Language Server。

语言工具配置位于 [`lua/plugins/lsp/`](lua/plugins/lsp/)。

- `mason.nvim` 管理语言服务器、格式化工具、代码检查工具和调试适配器。`mason-tool-installer.nvim` 确保预设工具已安装。
- `nvim-lspconfig` 提供语言服务器配置，Neovim 内置 LSP 客户端负责启动和附加服务器。仓库在 [`ftplugin/`](ftplugin/) 中调用 `vim.lsp.enable()`，启用 Lua、Bash、JSON、Markdown、TOML、XML、YAML 和 Docker 相关语言服务器。
- `conform.nvim` 在保存时运行配置的格式化工具，可回退到 LSP 格式化。`nvim-lint` 在读取和保存后异步运行配置的代码检查工具。
- `lazydev.nvim` 为 Lua Language Server 提供 Neovim API 的类型信息。`trouble.nvim` 集中展示诊断和 Quickfix 列表。

扩展语言支持时，先安装对应的语言服务器，再按需用 `vim.lsp.config()` 配置，并用 `vim.lsp.enable()` 启用。采用本仓库的组织方式时，可将这两步写入对应的 `ftplugin/<filetype>.lua`。

### Rust

[`lua/plugins/lang/rust.lua`](lua/plugins/lang/rust.lua) 使用 `rustaceanvim` 集成 `rust-analyzer`，并在读取 `Cargo.toml` 时加载 `crates.nvim`，提供依赖补全、悬浮提示和代码操作。Mason 的预设安装清单包含 `rust-analyzer`、CodeLLDB（`codelldb`）和 Taplo，其中 Taplo 为 TOML 文件提供 LSP 支持。

### 调试

[`lua/plugins/debug/dap.lua`](lua/plugins/debug/dap.lua) 配置了 DAP（Debug Adapter Protocol，调试适配器协议）客户端和界面。

- `nvim-dap` 管理调试会话、断点和单步执行。
- `nvim-dap-ui` 显示变量、调用栈、断点列表和交互式求值环境 REPL（Read–Eval–Print Loop）。
- `nvim-dap-virtual-text` 在代码旁内联显示变量值。

常用键位包括 `<leader>db` 切换断点、`<leader>dc` 启动或继续调试、`<leader>du` 切换调试界面。调试需要对应语言的调试适配器和启动或附加配置。Rust 调试可通过 `rustaceanvim` 使用 CodeLLDB。

### tmux 导航

[`vim-tmux-navigator`](lua/plugins/misc/tmux-navigator.lua) 将 `Ctrl+h`、`Ctrl+j`、`Ctrl+k` 和 `Ctrl+l` 映射为方向导航键。要在 Neovim 窗口和 tmux 窗格之间切换，还需配置 tmux 端的对应键位。
