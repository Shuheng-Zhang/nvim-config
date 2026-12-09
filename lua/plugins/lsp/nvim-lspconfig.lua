-- ================================
-- 预设 LSP 配置
--
-- 配置全局LSP能力
-- 为特定LSP特化配置
-- 配置全局LSP功能键位
-- ================================

return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      ---------- 全局LSP配置 ----------
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.foldingRange = {
        dynamicRegistration = false,
        -- lineFoldingOnly = true,
      }

      -- 统一配置 LSP 服务能力集
      vim.lsp.config("*", {
        -- Blink.cmp 加载时自动执行 deep-merge, 合并能力
        capabilities = capabilities,
      })

      ---------- 特定LSP配置 ----------

      -- 针对 docker-language-server 特化配置
      vim.lsp.config("docker_language_server", {
        init_options = { telemetry = "off" },
        root_dir = function(bufnr, on_dir)
          local root = vim.fs.root(bufnr, {
            "Dockerfile",
            "Containerfile",
            "compose.yaml",
            "compose.yml",
            "docker-compose.yaml",
            "docker-compose.yml",
            "docker-bake.hcl",
            "docker-bake.json",
            "docker-bake.override.hcl",
            "docker-bake.override.json",
            ".git",
          })
          on_dir(root or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end,
      })

      -- 针对 yamlls 特化配置
      vim.lsp.config("yamlls", {
        filetypes = { "yaml", "yaml.gitlab", "yaml.helm-values" },
      })

      -- NOTE: 当使用 angularls 时启用以下配置
      --
      -- 针对 angularls 特化配置
      -- 停用 angularls 提供的折叠服务, 避免冲突
      -- vim.lsp.config("angularls", {
      -- 	on_attach = function(client)
      -- 		client.server_capabilities.foldingRangeProvider = false
      -- 	end,
      -- })

      ---------- 全局LSP键位映射 ----------
      local function via_snacks(picker_name, fallback)
        return function()
          local ok, snacks = pcall(require, "snacks")
          if ok and snacks.picker and snacks.picker[picker_name] then
            snacks.picker[picker_name]()
          else
            fallback()
          end
        end
      end

      local function via_conform()
        return function()
          local ok, conform = pcall(require, "conform")
          if ok and conform then
            conform.format({ lsp_format = "fallback", timeout_ms = 2000 })
          else
            vim.lsp.buf.format()
          end
        end
      end

      -- LSP Buffer-Local 键位表
      local lsp_mappings = {
        { "<leader>la", vim.lsp.buf.code_action, "Code Actions", { "n", "x" } },
        { "<leader>lc", vim.lsp.codelens.run, "CodeLens Run", { "n" } },
        { "<leader>ld", via_snacks("lsp_definitions", vim.lsp.buf.definition), "Definitions", { "n" } },
        {
          "<leader>lD",
          via_snacks("lsp_type_definitions", vim.lsp.buf.type_definition),
          "Type Definitions",
          { "n" },
        },
        { "<leader>le", via_snacks("lsp_declarations", vim.lsp.buf.declaration), "Goto Declarations", { "n" } },
        { "<leader>lf", via_conform(), "Format Code", { "n" } },
        {
          "<leader>li",
          via_snacks("lsp_implementations", vim.lsp.buf.implementation),
          "Implementations",
          { "n" },
        },
        { "<leader>ln", vim.lsp.buf.rename, "Rename", { "n" } },
        { "<leader>lr", via_snacks("lsp_references", vim.lsp.buf.references), "References", { "n" } },
        { "gd", via_snacks("lsp_definitions", vim.lsp.buf.definition), "Goto Definitions", { "n" } },
        { "gD", via_snacks("lsp_declarations", vim.lsp.buf.declaration), "Goto Declarations", { "n" } },
        {
          "gl",
          function()
            vim.diagnostic.open_float({ source = true, scope = "line" })
          end,
          "Show Full Diagnostic",
          { "n" },
        },
        { "gO", via_snacks("lsp_symbols", vim.lsp.buf.document_symbol), "Goto Symbols(Buffer)", { "n" } },
        {
          "<leader>lS",
          via_snacks("lsp_workspace_symbols", function()
            vim.notify("Snacks picker not available", vim.log.levels.WARN)
          end),
          "Symbols(Workspace)",
          { "n" },
        },
      }

      local lsp_attach_group = vim.api.nvim_create_augroup("lsp-attach", { clear = true })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = lsp_attach_group,
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)

          -- 启用 CodeLen 虚拟文本显示
          if client and client:supports_method("textDocument/codeLens") then
            vim.lsp.codelens.enable(true, { bufnr = event.buf })
          end

          -- 启用 Inlay hints 支持
          if client and client:supports_method("textDocument/inlayHint") then
            local show = vim.g.inlay_hints ~= false and vim.fn.mode() ~= "i"
            vim.lsp.inlay_hint.enable(show, { bufnr = event.buf })
          end

          --- vim.keymap 替身
          --- @param key_mapping string 键位映射
          --- @param func function | string 功能函数或命令
          --- @param desc string 键位映射
          --- @param mode string[] 键位模式
          local keymap = function(key_mapping, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, key_mapping, func, { buf = event.buf, desc = desc })
          end

          for _, key_mapping in ipairs(lsp_mappings) do
            keymap(key_mapping[1], key_mapping[2], key_mapping[3], key_mapping[4])
          end
        end,
      })

      vim.api.nvim_create_autocmd("LspDetach", {
        group = lsp_attach_group,
        callback = function(ev)
          local buf = ev.buf

          local remaining = vim.tbl_filter(function(client)
            return client.id ~= ev.data.client_id
          end, vim.lsp.get_clients({ bufnr = buf }))

          if #remaining > 0 then
            return
          end

          for _, key_mapping in ipairs(lsp_mappings) do
            pcall(vim.keymap.del, key_mapping[4], key_mapping[1], { buf = buf })
          end
        end,
      })
    end,
  },
}
