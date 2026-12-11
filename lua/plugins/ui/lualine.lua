-- ================================
-- 底部状态栏
-- ================================

return {
  "nvim-lualine/lualine.nvim",
  event = { "VeryLazy" },
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local lsp_status_by_buf = {}

    local function lsp_status()
      local bufnr = vim.api.nvim_get_current_buf()
      local status = lsp_status_by_buf[bufnr]
      if status ~= nil then
        return status
      end

      local names = {}
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
        names[#names + 1] = client.name
      end

      status = #names > 0 and ("󱐋 " .. table.concat(names, ", ")) or "[NO_LSP]"
      lsp_status_by_buf[bufnr] = status
      return status
    end

    local lsp_indicator_group = vim.api.nvim_create_augroup("lualine-lsp-indicated", { clear = true })

    vim.api.nvim_create_autocmd({ "LspAttach", "LspDetach" }, {
      group = lsp_indicator_group,
      callback = vim.schedule_wrap(function(ev)
        lsp_status_by_buf[ev.buf] = nil
        require("lualine").refresh({ scope = "window", place = { "statusline" } })
      end),
    })

    vim.api.nvim_create_autocmd("BufWipeout", {
      group = lsp_indicator_group,
      callback = function(ev)
        lsp_status_by_buf[ev.buf] = nil
      end,
    })

    local lm = {}

    lm.mode = {
      "mode",
      fmt = function(str)
        return " " .. str
      end,
    }

    lm.filename = {
      "filename",
      symbols = { added = " ", modified = "󰛿 ", removed = " " }, -- changes diff symbols
      colored = true,
      fmt = function(str)
        local ft_icon =
          require("nvim-web-devicons").get_icon(vim.fn.expand("%:t"), vim.fn.expand("%:e"), { default = true })
        return ft_icon .. " " .. str
      end,
    }

    lm.progress = {
      "progress",
      fmt = function(str)
        return " " .. str
      end,
    }

    lm.diagnostics = {
      "diagnostics",
      sources = { "nvim_diagnostic" },
      sections = { "error", "warn" },
      symbols = { error = " ", warn = " ", info = " ", hint = " " },
      colored = true,
      update_in_insert = false,
      always_visible = false,
    }

    lm.diff = {
      "diff",
      colored = false,
      symbols = { added = " ", modified = "󰛿 ", removed = " " }, -- changes diff symbols
    }

    lm.lsp_servers = lsp_status

    require("lualine").setup({
      -- extensions = { "oil", "toggleterm" },
      options = {
        theme = "catppuccin-mocha",
        component_separators = { left = " ", right = "|" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
        disabled_filetypes = {
          statusline = {},
        },
      },
      sections = {
        lualine_a = { lm.mode },
        lualine_b = { "branch" },
        lualine_c = { lm.filename, lm.diff, lm.diagnostics },
        lualine_x = { { lm.lsp_servers }, "encoding", "fileformat" },
        lualine_y = { "location" },
        lualine_z = { lm.progress },
      },
    })

    -- 停用默认的模式指示器
    vim.opt.showmode = false
  end,
}
