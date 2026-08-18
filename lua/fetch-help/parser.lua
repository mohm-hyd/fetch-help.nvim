local adapters = require("fetch-help.adapters")

M = {}

---@param doc Document
---@return Block[]
function M.parse(doc)
    --local format = doc.source.format or "html"
    local adapter = adapters["pandoc"]

    --[[if not adapter then
        error("[fetch-help] No adapter found for format: " .. tostring(format))
    end

    local ok, ts_parser = pcall(vim.treesitter.get_string_parser, doc.raw, format)
    if not ok or not ts_parser then
        error("[fetch-help] Tree-sitter parser for '" .. tostring(format) .. "' is not installed.")
    end

    local trees = ts_parser:parse()

    if not trees or #trees == 0 then
        error("[fetch-help] Tree-sitter failed to parse buffer content")
    end]] --

    return adapter.convert(doc.raw, doc.source.format)
end

return M
