---@class Converter
---@field convert fun(content: string): string

local Pandoc = {}
local CALL = "pandoc"
local FROM_TAG = "--from"
local METADATA = "--metadata"
local TAG_VAR = "fetch_help_tag="
local LUA_FILTER = "--lua-filter"
local TO_TAG = "--to"
local VIMDOC = "vimdoc"

local source = debug.getinfo(1, "S").source
local path = source:sub(2)

local dir = vim.fn.fnamemodify(path, ":h")
local filter = dir .. "/pandoc_filter.lua"

function Pandoc.convert(tag, content, format)
    local result = vim.system({
        CALL,
        FROM_TAG, format,
        METADATA,
        TAG_VAR .. tag,
        LUA_FILTER, filter,
        TO_TAG, VIMDOC,
    }, {
        stdin = content,
    }):wait()

    if result.code ~= 0 then
        error(result.stderr)
    end

    return result.stdout
end

return Pandoc
