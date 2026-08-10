local fetch_help = require("fetch-help")

vim.api.nvim_create_user_command("Fetch", function(opts)
        if #opts.fargs < 2 then
            vim.notify("Usage: :Fetch <source> <page>", vim.log.levels.ERROR)
            return
        end

        fetch_help.open({
            source = opts.fargs[1],
            page = opts.fargs[2],
        })
    end,
    {
        nargs = "+",
    }
)
