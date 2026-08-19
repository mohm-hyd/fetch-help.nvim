---@class Converter
---@field convert fun(content: string): string

local Pandoc = {}

local source = debug.getinfo(1, "S").source
local path = source:sub(2)

local dir = vim.fn.fnamemodify(path, ":h")
local filter = dir .. "/pandoc_filter.lua"

function Pandoc.convert(tag, content, format)
    local result = vim.system({
        "pandoc",
        "--from", format,
        "--metadata",
        "fetch_help_tag=" .. tag,
        "--lua-filter", filter,
        "--to", "vimdoc",
    }, {
        stdin = content,
    }):wait()

    if result.code ~= 0 then
        error(result.stderr)
    end

    return result.stdout
end

return Pandoc
