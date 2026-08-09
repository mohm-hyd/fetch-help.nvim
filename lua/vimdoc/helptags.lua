local M = {}

function M.update_helptags(doc_dir)
    vim.cmd("helptags " .. vim.fn.fnameescape(doc_dir))
end

return M
