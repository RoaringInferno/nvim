require("nvim-tree").setup({
    renderer = {
        icons = {
            show = {
                file = false,
                folder = false,
                folder_arrow = true,
                git = true,
            },
        },
    },
    view = {
        width = 25,
        side = 'left',
    },
    sync_root_with_cwd = true, --fix to open cwd with tree
    respect_buf_cwd = true,
    update_cwd = true,
    update_focused_file = {
        enable = true,
        update_cwd = true,
        update_root = true,
    },
    renderer = {
        icons = {
            show = {
                file = true,
                folder = true,
                folder_arrow = true,
            },

            glyphs = {
                default = "[F]",
                symlink = "[S]",

                folder = {
                    arrow_closed = "=>",
                    arrow_open = "=^",
                    default = "[D]",
                    open = "[D]",
                    empty = "[E]",
                    empty_open = "[E]",
                },
            },
        },
    },
})

vim.g.nvim_tree_respect_buf_cwd = 1
