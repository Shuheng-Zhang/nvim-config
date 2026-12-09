-- ================================
-- 自动完成(Auto-Completion)
--
-- 使用 blink.cmp 实现, 结合 Rust
-- 开发, 更好的性能
--
-- 宿主机需要安装 Rust toolchain
-- 开发套件, 以支持软件包编译
-- ================================

return {
  {
    "saghen/blink.cmp",
    event = { "BufReadPre", "CmdlineEnter" },
    dependencies = {
      "saghen/blink.lib",
    },
    build = function()
      -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
      -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
      require("blink.cmp").build():pwait()
    end,

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        preset = "enter",
        ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "hide_signature", "fallback" },
        ["<C-s>"] = {
          function(cmp)
            cmp.show({ providers = { "snippets" } })
          end,
        },
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        accept = { auto_brackets = { enabled = true } },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500,
          treesitter_highlighting = true,
        },
        menu = {
          draw = {
            padding = { 2, 2 },
            columns = {
              { "kind_icon", gap = 1 },
              { "label", "label_description", gap = 1 },
              { "kind", gap = 1 },
            },
          },
        },
      },

      signature = {
        enabled = true,
      },

      snippets = { preset = "luasnip" },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },

      -- 优先使用 Rust 后端, 否则回退到 lua 实现
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
  },
}
