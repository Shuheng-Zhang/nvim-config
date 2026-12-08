-- ================================
-- 预设的 LSP 配置集合
--
-- 为主流 LSP 提供快速配置 
-- ================================

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		config = function()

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
		end,
	},
}
