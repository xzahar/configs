require("core.config")
require("core.autocmd")
require("core.lsp")
require("plugins.init")
require("core.keymap")

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
