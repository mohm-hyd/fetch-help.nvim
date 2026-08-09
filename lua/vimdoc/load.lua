local function load_doc(runtime_root, doc_dir, tag)
    if not vim.tbl_contains(vim.opt.runtimepath:get(), runtime_root) then
        vim.opt.runtimepath:prepend(runtime_root)
    end
    helptags.update_helptags(doc_dir)
    vim.cmd("help " .. vim.fn.fnameescape(tag))
end

-- Inside M.open(request):
if cache.check_cache(path) then
    print("Doc already exists: " .. doc.tag)
    load_doc(runtime_root, doc_dir, doc.tag)
    return
end

-- ... fetch, parse, render, write ...

local ok = writer.write(path, doc.output)
if ok then
    load_doc(runtime_root, doc_dir, doc.tag)
end
