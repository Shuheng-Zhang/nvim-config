-- ==========================================
-- 语言解析, 语法解析器和功能扩展管理
--
-- Tree-sitter 由三个部分组成:
-- Parser:
--  语法解析器, 将源码解析为语法树,
--  识别函数, 变量, 表达式, 参数, 注释等
--  语法节点
-- Query:
--  查询规则, 使用 .scm 文件定义查询规则
--  匹配并提取源码中符合规则的节点
-- Consumer:
--  功能消费者, 使用 Parser 和 Query 的结果
--  实现相关功能
--
-- Neovim 自0.5版本起内置了 Tree-sitter 支持,
-- 集成了解析引擎, 实现了一系列核心功能:
--  - 加载 Parser
--  - 对 Buffer 内容进行增量解析
--  - 维护语法树
--  - 提供语法节点访问接口
--  - 执行 Tree-sitter Query
-- 同时提供一套 vim.treesitter 命名空间
-- 的 API 供用户或其他插件使用
--
-- Neovim 已提供基于 Tree-sitter 的基础功能:
--  - 语法高亮
--  - 语法树解析
--  - Query 查询
--  - 代码折叠
--  - Language Injection(多语言嵌套解析)
--  - 语法节点访问
--  - 节点选择
--
-- nvim-treesitter.nvim 插件提供 Parser,
-- Query(.scm) 的管理和其他 tree-sitter 的
-- 功能增强, 如 textobjects, context 等
--
-- 新版本的 nvim-treesitter 要求 Neovim
-- 版本为 0.12 或以上, 宿主系统需安装
-- treesitter-cli 和 C 编译器, 如 gcc
-- 或 clang
-- ==========================================

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local ensure_installed = {
        "bash",
        "c",
        "lua",
        "luadoc",
        "html",
        "latex",
        "yaml",
        "vim",
        "vimdoc",
        "markdown",
        "markdown_inline",
        "rust",
      }

      local nt = require("nvim-treesitter")
      nt.setup({})
      vim.schedule(function()
        nt.install(ensure_installed)
      end)
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = { "BufNewFile", "BufReadPre" },
    init = function()
      vim.g.no_plugin_maps = true
    end,
    config = function()
      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")
      vim.keymap.set({ "o", "x" }, "of", function()
        select.select_textobject("@function.outer")
      end)
      vim.keymap.set({ "o", "x" }, "if", function()
        select.select_textobject("@function.inner")
      end)
      vim.keymap.set({ "o", "x" }, "oc", function()
        select.select_textobject("@class.outer")
      end)
      vim.keymap.set({ "o", "x" }, "ic", function()
        select.select_textobject("@class.inner")
      end)
      vim.keymap.set("n", "]f", function()
        move.goto_next_start("@function.outer")
      end)
      vim.keymap.set("n", "[f", function()
        move.goto_previous_start("@function.outer")
      end)
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },
}
