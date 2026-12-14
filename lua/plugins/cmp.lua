local cmp = require("cmp")
local ls = require("luasnip")

vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.api.nvim_set_hl(0, "CmpPmenuBorder", {
    fg = "#ffffff",
    bg = "#1e1e2e",
})
vim.api.nvim_set_hl(0, "CmpDoc", {
    bg = "#1e1e2e",
    fg = "#cdd6f4",
})
vim.api.nvim_set_hl(0, "CmpDocBorder", {
    fg = "#ffffff",
    bg = "#1e1e2e",
})

local kind_colors = {
    Function = "#89b4fa",
    Method = "#89b4fa",
    Variable = "#cba6f7",
    Constant = "#fab387",
    Class = "#f9e2af",
    Interface = "#f9e2af",
    Keyword = "#cba6f7",
    Text = "#a6e3a1",
    Snippet = "#94e2d5",
    Field = "#f38ba8",
    Property = "#f38ba8",
    Module = "#89dceb",
}

local source_colors = {
    nvim_lsp = "#89b4fa",
    luasnip = "#cba6f7",
    buffer = "#a6e3a1",
    path = "#f9e2af",
}

for kind,   color in pairs(  kind_colors) do vim.api.nvim_set_hl(0, "CmpItemKind" .. kind, { fg = color, }) end
for source, color in pairs(source_colors) do vim.api.nvim_set_hl(0, "CmpItemMenu" .. source, { fg = color, }) end

local kind_icons = {
    Text = "[Txt]",
    Method = "[Met]",
    Function = "[Fnc]",
    Constructor = "[Con]",
    Field = "[Fld]",
    Variable = "[Var]",
    Class = "[Cls]",
    Interface = "[Itf]",
    Module = "[Mod]",
    Property = "[Prp]",
    Unit = "[Unt]",
    Value = "[Val]",
    Enum = "[Enm]",
    Keyword = "[Kwd]",
    Snippet = "[Snp]",
    Color = "[Clr]",
    File = "[Pat]",
    Reference = "[Ref]",
    Folder = "[Dir]",
    EnumMember = "[EnM]",
    Constant = "[Cst]",
    Struct = "[Sct]",
    Event = "[Evt]",
    Operator = "[Opr]",
    TypeParameter = "[Typ]",
}

local source_icons = {
    nvim_lsp = "{LSP}",
    luasnip = "{Snp}",
    buffer = "{Buf}",
    path = "{Pth}"
}

cmp.setup({
    snippet = { expand = function(args) ls.lsp_expand(args.body) end, },

    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "path" },
        { name = "buffer" },
    }),

    window = {
        completion = {
            max_height = 10,
            scrollbar = true,
            border = "rounded",
            winhighlight = "Normal:CmpPmenu,FloatBorder:CmpPmenuBorder",
        },
        documentation = {
            max_height = 16,
            max_width = 60,
            border = "rounded",
            winhighlight = "Normal:CmpDoc,FloatBorder:CmpDocBorder",
        },
    },

    view = {
        docs = {
            auto_open = true,
        },
    },

    formatting = {
        format = function(entry, item)
            item.kind = (kind_icons[item.kind] or "")
            item.menu = source_icons[entry.source.name] or ""
            item.menu_hl_group = "CmpItemMenu" .. entry.source.name
            return item
        end,
        fields = { "menu", "kind", "abbr" },
    },

    mapping = cmp.mapping.preset.insert({
        ["<C-n>"] = cmp.mapping.select_next_item(),
        ["<C-p>"] = cmp.mapping.select_prev_item(),

        ["<C-g>"] = function()
            if cmp.visible_docs() then
                cmp.close_docs()
            else
                cmp.open_docs()
            end
        end,

        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),

        ["<CR>"] = cmp.mapping.confirm({ select = false, }),

        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.confirm({ select = true })
            else
                fallback()
            end
        end, { "i", "s" }),

        ["<C-k>"] = cmp.mapping(function() if ls.expand_or_jumpable() then ls.expand_or_jump() end end, { "i", "s" }),
        ["<C-j>"] = cmp.mapping(function() if ls.jumpable(-1) then ls.jump(-1) end end, { "i", "s" }),
    }),
})

local cmp = require("cmp")

-- Search mode: / and ?
cmp.setup.cmdline({ "/", "?" }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = "buffer" },
    },
})

-- Command mode: :
cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = "path" },
    }, {
        { name = "cmdline" },
    }),
    matching = {
        disallow_symbol_nonprefix_matching = false,
    },
})

require("luasnip").config.setup({
    history = true,
    update_events = "TextChanged,TextChangedI",
    enable_autosnippets = true,
})
