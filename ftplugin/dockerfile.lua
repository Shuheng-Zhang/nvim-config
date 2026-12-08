-- ================================
-- LSP 配置(Dockerfile)
-- ================================

vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 4
vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4

vim.lsp.enable("docker_language_server")
