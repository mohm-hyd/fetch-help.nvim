local config   = require("fetch-help.config")
local fetchers = require("fetch-help.fetchers")
local parser   = require("fetch-help.parser")
local toc      = require("fetch-help.toc")
local renderer = require("fetch-help.render")
local writer   = require("fetch-help.writer")
local cache    = require("fetch-help.cache")
local helptags = require("fetch-help.helptags")

local M        = {}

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

---@param request OpenRequest
function M.open(request)
    print("Getting the docs for:", request.page)
    local source = config.options.sources[request.source]

    if not source then
        print("Unknown source: " .. request.source)
        return
    end

    local doc = {
        source = source,
        page = request.page,
        tag = request.source .. "." .. request.page,
    }

    local path = config.options.output_dir .. "/" .. doc.source.name .. "/doc/" .. doc.tag .. ".txt"

    local doc_dir = vim.fn.fnamemodify(path, ":h")
    local runtime_root = vim.fn.fnamemodify(doc_dir, ":h")

    if cache.check_cache(path) then
        print("Doc already exists: " .. doc.tag)

        helptags.update_helptags(doc_dir)
        vim.cmd("help " .. doc.tag)
        return
    end

    ---@cast doc Document
    local raw, err = fetchers[doc.source.fetcher].fetch(doc)
    if not raw then
        vim.notify(
            "Failed to fetch " .. doc.tag .. ": " .. err,
            vim.log.levels.ERROR
        )
        return
    end

    doc.raw = raw
    doc.content = assert(parser.parse(doc))

    toc.inject(doc)

    doc.output = renderer.render(doc)

    local ok = writer.write(path, doc.output)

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
