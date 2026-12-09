-- ================================
-- 全局自定义文件类型
--
-- 向 Neovim 声明自定义文件类型
-- ================================

vim.filetype.add({
  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
    ["docker-compose.override.yml"] = "yaml.docker-compose",
    ["docker-compose.override.yaml"] = "yaml.docker-compose",
    ["compose.override.yml"] = "yaml.docker-compose",
    ["compose.override.yaml"] = "yaml.docker-compose",
  },
  pattern = {
    [".*/[Dd]ocker%-[Cc]ompose%.[^/]*%.ya?ml"] = "yaml.docker-compose",
    [".*/[Cc]ompose%.[^/]*%.ya?ml"] = "yaml.docker-compose",
  },
})
