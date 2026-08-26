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
local filter = dir .. "/pandoc/"
local date = "%Y%B%d"
local heading_increment = 0
function Pandoc.convert(tag, content, format)
    local result = vim.system({
        CALL,
        FROM_TAG, format,
        "--shift-heading-level-by=0",
        "--metadata=project:" .. tag,
        "--metadata=vimversion:${VIM_VERSION:-''}",
        "--metadata=toc:${TOC:-true}",
        "--metadata=description:${DESCRIPTION:-''}",
        "--metadata=titledatepattern:${TITLE_DATE_PATTERN:-" .. date .. "}",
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
        stdin = content,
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
