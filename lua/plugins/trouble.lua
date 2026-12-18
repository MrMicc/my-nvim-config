return {
    {
        "folke/trouble.nvim",
        lazy = false,
        config = function()
            require 'trouble'.setup {
                follow = true,
                auto_refresh = true,
                modes = {
                    diagnostics = {
                        auto_open = true,
                        auto_close = true,
                        open_no_results = true,
                    },
                },
                signs = {
                    error = conf.signs.error,
                    warning = conf.signs.warn,
                    hint = conf.signs.hint,
                    information = conf.signs.info,
                    other = conf.signs.other
                },
                win = {
                    size = 0.20,
                    wo = {
                        wrap = true,
                    },
                },
            }
        end,
        cmd = "Trouble",
        keys = {
            {
                "<leader>xx",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Diagnostics (Trouble)",
            },
            {
                "<leader>ud",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Show diagnostics panel",
            },
            {
                "<leader>xX",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Buffer Diagnostics (Trouble)",
            },
            {
                "<leader>ks",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Symbols (Trouble)",
            },
            {
                "<leader>kl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "LSP Definitions / references / ... (Trouble)",
            },
            {
                "<leader>xL",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Location List (Trouble)",
            },
            {
                "<leader>xQ",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Quickfix List (Trouble)",
            },
        },
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },
}
