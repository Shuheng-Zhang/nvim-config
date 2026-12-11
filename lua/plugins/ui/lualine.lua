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
    local lsp_names = ""

    local function update_lsp_names(bufnr, detaching_id)
      local names = {}
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
        if client.id ~= detaching_id then
          names[#names + 1] = client.name
        end
      end
      lsp_names = table.concat(names, ", ")
    end

    vim.api.nvim_create_autocmd({ "LspAttach", "LspDetach", "BufEnter" }, {
      group = vim.api.nvim_create_augroup("lualine-lsp-indicated", { clear = true }),
      callback = function(ev)
        if ev.buf ~= vim.api.nvim_get_current_buf() then
          return
        end

        local detaching_id = ev.event == "LspDetach" and ev.data.client_id or nil
        update_lsp_names(ev.buf, detaching_id)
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

    lm.lsp_servers = function()
      if lsp_names and lsp_names ~= "" then
        return "󱐋 " .. lsp_names
      else
        return "[NO_LSP]"
      end
    end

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
