---@type vim.lsp.Config
return {
  cmd = { 'remark-language-server', '--stdio' },
  filetypes = { 'markdown' },
  root_markers = {
    '.remarkrc',
    '.remarkrc.json',
    '.remarkrc.js',
    '.remarkrc.cjs',
    '.remarkrc.mjs',
    '.remarkrc.yml',
    '.remarkrc.yaml',
    '.remarkignore',
    'package.json',
  },
  settings = {
    remark = {
      -- Если true, сервер будет работать только при наличии файла конфигурации
      requireConfig = false,
    },
  },
}
