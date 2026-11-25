local lualine = require('lualine')

local diagnostics = {
    "diagnostics",
    sources = { "nvim_diagnostic" },
    sections = { "error", "warn", "info", "hint" },
    symbols = { error="[E]:", warn="[W]:", info="[I]:", hint="[H]:" },
    colored = true,
    update_in_insert = false,
    always_visible = true,
    cond = function() return vim.bo.filetype ~= "markdown" end,
}

local linter = {
    function()
        local running = require("lint").get_running()
        if #running > 0 then
            return "Linting..."
        end
        return ""
    end,
    color = { fg = "#e0af68" },
}

local mode = {
    "mode",
    fmt = function(str)
        return " -- " .. str .. " -- "
    end,
}

local branch = {
    "branch",
    icon = "{Git} ",
}

lualine.setup({
    options = {
        icons_enabled = false,
        theme = "auto", --auto allows for theme switching
        component_separators = { left = "", right = "" },
        section_separators = {},
        disabled_filetypes = { "dashboard" },
        always_divide_middle = true,
    },

    sections = {
        lualine_a = { branch },
        lualine_b = { mode },
        lualine_c = { diagnostics },
        lualine_x = { linter },
        lualine_y = { "fileformat", "filetype" },
        lualine_z = { "location" },
    },
    extensions = { 'nvim-tree' },
})
