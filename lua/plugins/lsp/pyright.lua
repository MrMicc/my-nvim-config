local python = require 'plugins.lsp.python'

local on_attach_pyright = function(client, bufnr)
    require("plugins.lsp.utils.on_attach_options").get {
        format_on_save = true,
        format = true,
        lsp_client = 'pyright'
    }(client, bufnr)

    vim.cmd [[
        nnoremap <silent> dn :lua require('dap-python').test_method()<CR>
        nnoremap <silent> df :lua require('dap-python').test_class()<CR>
        vnoremap <silent> ds <ESC>:lua require('dap-python').debug_selection()<CR>
    ]]
end

vim.lsp.config('pyright', {
    on_attach = on_attach_pyright,
    capabilities = require 'plugins.lsp.utils.capabilities_options'.default,
    filetypes = { 'python', 'py' },
    root_dir = function(bufnr, on_dir)
        local filename = vim.api.nvim_buf_get_name(bufnr)
        on_dir(python.get_root_dir(filename))
    end,
    before_init = function(_, config)
        local root_dir = config.root_dir or vim.fn.getcwd()

        config.settings = config.settings or {}
        config.settings.python = config.settings.python or {}
        config.settings.python.pythonPath = python.find_python(root_dir)
        config.settings.python.analysis = vim.tbl_deep_extend('force', config.settings.python.analysis or {}, {
            autoSearchPaths = true,
            diagnosticMode = 'openFilesOnly',
            useLibraryCodeForTypes = true,
            extraPaths = python.get_extra_paths(root_dir),
        })
    end,
})
