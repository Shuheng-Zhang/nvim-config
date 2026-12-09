-- ==========================================
-- 基于 blink.lib 的智能匹配和彩虹高亮
-- ==========================================

return {
  {
    "saghen/blink.pairs",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = "saghen/blink.lib",
    version = "*",
    build = function()
      require("blink.pairs").build():pwait()
    end,

    --- @module 'blink.pairs'
    --- @type blink.pairs.Config
    opts = {
      mappings = {
        enabled = true,
        cmdline = true,
        disabled_filetypes = {},
        wrap = {
          -- move closing pair via motion
          ["<C-b>"] = "motion",
          -- move opening pair via motion
          ["<C-S-b>"] = "motion_reverse",
          -- set to 'treesitter' or 'treesitter_reverse' to use treesitter instead of motions
          -- set to nil, '' or false to disable the mapping
          -- for normal mode mappings, only supports 'motion' and 'motion_reverse'
          -- normal_mode = {}
        },
        -- see the defaults:
        -- https://github.com/Saghen/blink.pairs/blob/main/lua/blink/pairs/config/mappings.lua#L52
        pairs = {},
      },
      highlights = {
        enabled = true,
        -- requires require('vim._core.ui2').enable({}), otherwise has no effect
        cmdline = false,
        -- set to { 'BlinkPairs' } to disable rainbow highlighting
        groups = { "BlinkPairsRed", "BlinkPairsYellow", "BlinkPairsBlue", "BlinkPairsOrange", "BlinkPairsCyan" },
        -- pairs whose nesting is counted separately from the rest, or `true` for every pair
        -- separate = { "<" },
        unmatched_group = "BlinkPairsUnmatched",

        -- highlights matching pairs under the cursor
        matchparen = {
          -- optionally only for the given token types, e.g. 'delimiter'
          enabled = false,
          -- known issue where typing won't update matchparen highlight, disabled by default
          cmdline = false,
          -- also include pairs not on top of the cursor, but surrounding the cursor
          -- optionally only for the given token types, which must be a subset of `enabled`,
          -- if defined
          include_surrounding = false,
          group = "BlinkPairsMatchParen",
          priority = 250,
        },
      },
      debug = false,
    },
  },
}
