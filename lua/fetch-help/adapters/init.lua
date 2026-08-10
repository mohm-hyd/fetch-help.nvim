local M = {}

local adapters = {
    html = "fetch-help.adapters.html",
    markdown = "fetch-help.adapters.markdown",
    rst = "fetch-help.adapters.rst",
}

return setmetatable(M, {
    __index = function(tbl, key)
        local module_path = adapters[key]
        if module_path then
            local adapter = require(module_path)
            rawset(tbl, key, adapter)
            return adapter
        end
        return nil
    end,
})
