return {
    {
        "michaelb/sniprun",
        build = 'sh install.sh',
        config = function()
            ---@diagnostic disable-next-line: undefined-field
            require "sniprun".setup {
                display = {
                    "Terminal", --# display results in a terminal split
                },
                interpreter_options = {
                    Python3_original = {
                        error_truncate = "long",
                    },
                },
                live_mode_toggle = 'enable',
                live_display = { "TerminalOk" },
                display_options = {
                    terminal_scrollback = vim.o.scrollback,
                    terminal_line_number = true,
                    terminal_signcolumn = true,
                    terminal_position = "horizontal",
                    terminal_width = 45,
                    terminal_height = 20,
                    notification_timeout = 5
                },
            }
        end,
    },
}
