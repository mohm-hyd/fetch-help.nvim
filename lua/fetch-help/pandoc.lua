---@class Converter
---@field convert fun(content: string): string

local Pandoc = {}

function Pandoc.convert(content, format)
    local result = vim.system({
        "pandoc",
        "--from", format,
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
