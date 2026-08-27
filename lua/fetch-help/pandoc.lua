---@class Converter
---@field convert fun(content: string): string

local Pandoc = {}

function Pandoc.convert(doc)
    local CALL = "pandoc"
    local FROM_TAG = "--from"

    local source = debug.getinfo(1, "S").source
    local path = source:sub(2)

    local dir = vim.fn.fnamemodify(path, ":h")
    local filter = dir .. "/pandoc/"
    local heading_increment = 0
    local description = doc.source.description or ""

    local result = vim.system({
        CALL,
        FROM_TAG, doc.source.format,
        "--shift-heading-level-by=0",
        "--metadata=project:" .. doc.tag,
        "--metadata=toc:${TOC:-true}",
        "--metadata=description:" .. description,
        "--metadata=dedupsubheadings:${DEDUP_SUBHEADINGS:-true}",
        "--metadata=ignorerawblocks:${IGNORE_RAWBLOCKS:-true}",
        "--metadata=docmapping:${DOC_MAPPING:-false}",
        "--metadata=docmappingproject:${DOC_MAPPING_PROJECT_NAME:-true}",
        "--metadata=treesitter:${TREESITTER:-true}",
        "--metadata=incrementheadinglevelby:" .. heading_increment,
        "--lua-filter=" .. filter .. "include-files.lua",
        "--lua-filter=" .. filter .. "skip-blocks.lua",
        "-t", filter .. "panvimdoc.lua",
    }, {
        stdin = doc.raw,
        env = {
            -- Pass the correct search path to Pandoc's internal Lua runtime
            LUA_PATH = filter .. "?.lua;" .. (vim.env.LUA_PATH or ""),
        },
    }
    ):wait()

    if result.code ~= 0 then
        error(result.stderr)
    end

    return result.stdout
end

return Pandoc
