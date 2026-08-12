local M   = {}

---@class ConfigOptions
---@field output_dir string?
---@field auto_load_doc_path boolean?
---@field sources table<string,Source>

---@type ConfigOptions
M.options = {
    output_dir = vim.fn.stdpath("data") .. "/fetch-help",
    auto_load_doc_path = true,
    sources = {}
}

local function add_to_runtime()
    for _, source in pairs(M.options.sources) do
        local runtime_root = M.options.output_dir .. "/" .. source.name
        local doc_dir = runtime_root .. "/doc"

        if vim.fn.isdirectory(doc_dir) == 1
            and not vim.tbl_contains(vim.opt.runtimepath:get(), runtime_root)
        then
            vim.opt.runtimepath:prepend(runtime_root)
        end
    end
end

function M.setup(opts)
    M.options = vim.tbl_deep_extend(
        "force",
        M.options, opts or {}
    )
    if M.options.auto_load_doc_path then
        add_to_runtime()
    end
end

return M
