local capabilities_options = require 'plugins.lsp.utils.capabilities_options'
local on_attach_options = require 'plugins.lsp.utils.on_attach_options'
local python = require 'plugins.lsp.python'

vim.lsp.config('jedi_language_server', {
    on_attach = on_attach_options.get { lsp_client = 'jedi_language_server' },
    capabilities = capabilities_options.default,
    filetypes = { 'python' },
    root_dir = function(bufnr, on_dir)
        local filename = vim.api.nvim_buf_get_name(bufnr)
        on_dir(python.get_root_dir(filename))
    end,
    before_init = function(_, config)
        local root_dir = config.root_dir or vim.fn.getcwd()

        config.init_options = vim.tbl_deep_extend('force', config.init_options or {}, {
            workspace = {
                environmentPath = python.find_venv(root_dir),
                extraPaths = python.get_extra_paths(root_dir),
            },
        })
    end,
})
