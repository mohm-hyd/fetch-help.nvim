local M   = {}

---@class ConfigOptions
---@field output_dir string?
---@field sources table<string,Source>

---@type ConfigOptions
M.options = {
    output_dir = vim.fn.stdpath("data") .. "/vimdoc",
    sources = {}
}

function M.setup(opts)
    M.options = vim.tbl_deep_extend(
        "force",
        M.options,
        opts or {}
    )
end

return M
