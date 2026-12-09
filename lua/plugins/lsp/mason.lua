-- ==========================================
-- LSP, Linter, Formatter, DAP 包管理器
--
-- 提供搜索, 安装, 更新, 删除等管理功能
--
-- 为了更好的使用体验, 请确保宿主机拥有良好
-- 的互联网访问能力(科学上网)
-- ==========================================

return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = "VimEnter",
    dependencies = {
      {
        "mason-org/mason.nvim",
        cmd = { "Mason" },
        event = { "BufReadPre" },
        opts = {
          ui = {
            icons = {
              package_installed = "",
              package_pending = "",
              package_uninstalled = "",
            },
            border = "rounded",
            backdrop = 80,
          },
          -- PATH = "skip",
        },
      },
    },

    opts = {
      ensure_installed = {
        -- Lua
        "lua-language-server",
        "stylua",

        -- bash
        "bash-language-server",
        "shfmt",
        "shellcheck",

        -- json
        "json-lsp",

        -- Java
        -- "jdtls",
        -- "java-debug-adapter",
        -- "java-test",
        -- "vscode-spring-boot-tools",
        -- "google-java-format", -- formatter

        -- Docker, docker-compose
        "docker-language-server",
        "dockerfmt",

        -- xml
        "lemminx",

        -- yaml
        "yaml-language-server",
        "yamllint",

        -- markdown
        "marksman",
        "markdownlint-cli2",

        -- Rust
        "rust-analyzer",
        "codelldb",
        "taplo",

        "prettierd",
        "hadolint",
      },
    },
  },
}
