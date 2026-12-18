-- #22668 adds lua-loader. A builtin Lua module which byte-compiles and caches Lua files (speeds up load times). To enable, add vim.loader.enable() to your init.lua.
vim.loader.enable()

-- Neovim 0.11 does not always initialize the wildcard LSP config table eagerly.
-- blink.cmp expects it to exist during plugin source.
if vim.fn.has("nvim-0.11") == 1 and vim.lsp.config and vim.lsp.config["*"] == nil then
    vim.lsp.config("*", {})
end

require("user.utils")

require("user.settings")

require("user.keymaps")

require("user.lazy")

require("user.autocmds")

require('user.winbar')

require('user.wsl')

require("user.colemak")

require("user.colorscheme")

require("user.macros")
