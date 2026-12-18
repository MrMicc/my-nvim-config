local util = require 'lspconfig.util'

local M = {}

M.root_markers = {
    'pyproject.toml',
    'setup.py',
    'setup.cfg',
    'requirements.txt',
    'Pipfile',
    'pyrightconfig.json',
    '.git',
}

function M.get_root_dir(filename)
    return util.root_pattern(unpack(M.root_markers))(filename) or vim.fs.dirname(filename)
end

function M.find_venv(root_dir)
    local env_venv = vim.env.VIRTUAL_ENV
    if type(env_venv) == 'string' and env_venv ~= '' then
        return env_venv
    end

    for _, venv_dir in ipairs({ '.venv', 'venv', 'env' }) do
        local venv_path = util.path.join(root_dir, venv_dir)
        local python_path = util.path.join(venv_path, 'bin', 'python')
        if vim.uv.fs_stat(python_path) then
            return venv_path
        end
    end
end

function M.find_python(root_dir)
    local venv_path = M.find_venv(root_dir)
    if venv_path then
        return util.path.join(venv_path, 'bin', 'python')
    end

    return vim.fn.exepath('python3')
end

function M.get_extra_paths(root_dir)
    local extra_paths = {}
    local src_dir = util.path.join(root_dir, 'src')

    if vim.uv.fs_stat(src_dir) then
        table.insert(extra_paths, src_dir)
    end

    return extra_paths
end

return M
