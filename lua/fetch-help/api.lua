local converter = require("fetch-help.pandoc")
local writer    = require("fetch-help.writer")
local cache     = require("fetch-help.cache")
local helptags  = require("fetch-help.helptags")

local M         = {}

---@param runtime_root string
---@param doc_dir string
---@param tag string
local function load_doc(runtime_root, doc_dir, tag)
    if not vim.tbl_contains(vim.opt.runtimepath:get(), runtime_root) then
        vim.opt.runtimepath:prepend(runtime_root)
    end
    helptags.update_helptags(doc_dir)
    vim.cmd("help " .. vim.fn.fnameescape(tag))
end
--Source needs description and format
function M.local_add(request)
    local path = request.path
    local name = request.name
    local source = request.source
    local doc_dir = vim.fn.fnamemodify(path, ":h")
    local runtime_root = vim.fn.fnamemodify(doc_dir, ":h")

    local doc = {
        source = source,
        tag = name,
    }

    -- if cache.check_cache(path) then
    --     print("Doc already exists: ")
    --     load_doc(runtime_root, doc_dir, doc.tag)
    --     return
    -- end


    doc.raw = vim.fn.readfile(path)
    doc.content = assert(converter.convert(doc))

    local ok = writer.write(path, doc.content)

    if ok then
        load_doc(runtime_root, doc_dir, doc.tag)
    else
        vim.notify(
            "Failed to write documentation: " .. doc.tag,
            vim.log.levels.ERROR
        )
        return
    end
end

return M
