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

vim.api.nvim_create_user_command("Fetchlocal", function(opts)
        fetch_help.local_add({
            name = opts.fargs[1],
            path = opts.fargs[2],
            decription = opts.fargs[3],
            format = opts.fargs[4]
        })
    end,
    {
        nargs = "+",
    }
)
