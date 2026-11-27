local mc = require("multicursor-nvim")
mc.setup()

local function map(m, k, v) vim.keymap.set(m, k, v, { noremap = true, silent = true }) end

map({"n", "x"}, "<up>", function() mc.lineAddCursor(-1) end)
map({"n", "x"}, "<down>", function() mc.lineAddCursor(1) end)
map({"n", "x"}, "<leader><up>", function() mc.lineSkipCursor(-1) end)
map({"n", "x"}, "<leader><down>", function() mc.lineSkipCursor(1) end)

map({"n", "x"}, "<leader>n", function() mc.matchAddCursor(1) end)
map({"n", "x"}, "<leader>N", function() mc.matchAddCursor(-1) end)

map({"n", "x"}, "<c-q>", mc.toggleCursor)

mc.addKeymapLayer(function(layerSet)

    -- Select a different cursor as the main one.
    layerSet({"n", "x"}, "<left>", mc.prevCursor)
    layerSet({"n", "x"}, "<right>", mc.nextCursor)

    -- Delete the main cursor.
    layerSet({"n", "x"}, "<leader>x", mc.deleteCursor)

    -- Enable and clear cursors using escape.
    layerSet("n", "<esc>", function()
        if not mc.cursorsEnabled() then
            mc.enableCursors()
        else
            mc.clearCursors()
        end
    end)
end)

