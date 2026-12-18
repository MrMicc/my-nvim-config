local on_attach_options = require("plugins.lsp.utils.on_attach_options")
local rpc = require("typescript-tools.rpc")
local plugin_config = require("typescript-tools.config")
local util = require("typescript-tools.utils")

local version_ok, version_msg = util.check_minimum_nvim_version()
if not version_ok then
    vim.notify(string.format("[typescript-tools.nvim] %s", version_msg), vim.log.levels.ERROR)
    return
end

plugin_config.load_settings({
    separate_diagnostic_server = true,
    publish_diagnostic_on = "insert_leave",
    expose_as_code_action = "all",
    complete_function_calls = true,
    code_lens = "on"
})

vim.lsp.config('typescript-tools', {
    cmd = function(...)
        return rpc.start(...)
    end,
    filetypes = {
        "typescript",
        "vue",
        "javascript"
    },
    root_dir = function(bufnr, on_dir)
        on_dir(util.get_root_dir(bufnr))
    end,
    single_file_support = true,
    on_attach = on_attach_options.get({
        inlay = true,
        format_on_save = false,
        rename = true,
        format = false,
        lsp_client = 'typescript-tools'
    }),
})

vim.lsp.enable('typescript-tools')
