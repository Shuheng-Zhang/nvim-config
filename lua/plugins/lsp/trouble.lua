return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<CMD>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Trouble: Buffer Diagnostics" },
      { "<leader>xX", "<CMD>Trouble diagnostics toggle<CR>", desc = "Trouble: Workspace Diagnostics" },
      { "<leader>xq", "<CMD>Trouble qflist toggle<CR>", desc = "Trouble: Quickfix List" },
    },
  },
}
