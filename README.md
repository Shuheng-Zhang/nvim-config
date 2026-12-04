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
