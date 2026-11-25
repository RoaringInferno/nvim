require("barbar").setup({
    icons = {
        buffer_index = false,
        buffer_number = false,
        button = "x",
        diagnostics = {
            [vim.diagnostic.severity.ERROR] = { enabled = false, icon = "[E] " },
            [vim.diagnostic.severity.WARN]  = { enabled = false, icon = "[W] " },
            [vim.diagnostic.severity.INFO]  = { enabled = false, icon = "[I] " },
            [vim.diagnostic.severity.HINT]  = { enabled = false, icon = "[H] " },
        },
        filetype = { enabled = false, },
        separator = {
            left = "|",
            right = "",
        },
        modified = {
            button = "*",
        },
        pinned = {
            button = "#",
            filename = true,
        },
        current = {
            buffer_index = true,
            separator = {
                left = "|",
                right = "",
            },
        },
        inactive = {
            separator = {
                left = "",
                right = "",
            },
        },
    },
})
