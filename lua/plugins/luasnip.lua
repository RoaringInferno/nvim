local ls = require("luasnip")

local M = {}

local root = vim.fn.stdpath("config") .. "/snip"
local enabled = {}
local filetypes = {}

local function exists(name)
    local path = root .. "/" .. name .. ".lua"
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

function M.enable(name)
    if not exists(name) then return end
    if enabled[name] then return end

    local snippets = load_file(name)

    ls.add_snippets(nil, snippets, {
        key = "snippet-file:" .. name,
    })
    print("Enabled snippet: " .. name)

    enabled[name] = true
    filetypes[name] = vim.tbl_keys(snippets)
end

function M.disable(name)
    if not exists(name) then return end
    if not enabled[name] then return end

    -- Reusing the key removes the previous collection.
    ls.add_snippets(nil, {}, {
        key = "snippet-file:" .. name,
        refresh_notify = false,
    })

    for _, ft in ipairs(filetypes[name]) do
        ls.refresh_notify(ft)
    end

    enabled[name] = nil
    filetypes[name] = nil

    ls.clean_invalidated()
end

function M.toggle(name)
    if not exists(name) then return end
    if enabled[name] then
        M.disable(name)
    else
        M.enable(name)
    end
end

function M.is_enabled(name)
    return not not enabled[name]
end

function M.list()
    return vim.tbl_keys(enabled)
end

function M.exists(name)
    return exists(name)
end

function M.reload()
    local names = vim.tbl_keys(enabled)

    for _, name in ipairs(names) do
        M.disable(name)
        M.enable(name)
    end

    return #names
end

return M
