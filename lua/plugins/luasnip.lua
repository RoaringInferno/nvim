local ls = require("luasnip")

local M = {}

local root = vim.fs.normalize(vim.fn.stdpath("config") .. "/snip")
local enabled_packs = {}
local loaded_snippets = {}

local function exists(name)
    assert(type(name) == "string")
    local path = vim.fs.normalize(root .. "/" .. name .. ".lua")
    return vim.fn.filereadable(path) == 1
end

local function load_file(name)
    if not exists(name) then return end
    local path = vim.fs.normalize(root .. "/" .. name .. ".lua")

    assert(path:sub(1, #root + 1) == root .. "/", "Invalid snippet path")
    local chunk, err = loadfile(path)
    assert(chunk, err)

    setfenv(chunk, ls.get_snip_env())

    local snippets = chunk()
    assert(type(snippets) == "table", "Expected a snippet table")

    return snippets
end

function M.enable(name, diag)
    if not exists(name) then 
        if diag then print("Snipppet pack " .. name .. " does not exist") end
        return
    end
    if enabled_packs[name] then 
        if diag then print("Snippet pack " .. name .. " is already enabled") end
        return
    end

    local snippets = load_file(name)

    ls.add_snippets("all", snippets, {
        key = "snippet-file:" .. name,
    })
    if diag then print("Enabled snippet pack: " .. name) end

    enabled_packs[name] = true
    loaded_snippets[name] = snippets
end

function M.disable(name, diag)
    if not exists(name) then 
        if diag then print("Snippet pack " .. name .. " does not exist") end
        return
    end
    if not enabled_packs[name] then 
        if diag then print("Snippet pack " .. name .. " is already disabled") end
        return
    end

    -- Reusing the key removes the previous collection.
    ls.add_snippets("all", {}, {
        key = "snippet-file:" .. name,
        refresh_notify = false,
    })

    for ft in pairs(loaded_snippets[name]) do
        ls.refresh_notify(ft)
    end

    enabled_packs[name] = nil
    loaded_snippets[name] = nil

    if diag then print("Disabled snippet pack: " .. name) end

    ls.clean_invalidated()
end

function M.toggle(name, diag)
    if not exists(name) then
        if diag then print("Snippet pack " .. name .. " does not exist") end
        return
    end
    if enabled_packs[name] then
        M.disable(name, diag)
    else
        M.enable(name, diag)
    end
end

function M.is_enabled(name)
    return not not enabled_packs[name]
end

function M.status()
    return vim.tbl_keys(enabled_packs)
end

function M.exists(name)
    return exists(name)
end

function M.reload(diag)
    local names = vim.tbl_keys(enabled_packs)

    for _, name in ipairs(names) do
        M.disable(name, false)
        M.enable(name, false)
    end

    if diag then print(("Reloaded %d snippet packs"):format(#names)) end
end

function M.list()
    local snippets = {}
    for pack, pack_snippets in pairs(loaded_snippets) do
        for _, snippet in ipairs(pack_snippets) do
            -- vim.print(snippet.description)
            table.insert(snippets, {
                pack = pack,
                name = snippet.name,
                trigger = snippet.trigger,
                description = snippet.description,
                -- snippet = snippet,
            })
        end
    end
    
    table.sort(snippets, function(a, b)
        if a.pack ~= b.pack then
            return a.pack < b.pack
        end
        return (a.trigger or "") < (b.trigger or "")
    end)

    return snippets
end

return M
