local convert = "pandoc"
local input = "./tests/camera.rst"
local format_flag = "--from"
local format = "rst"
local output_flag = "--to"
local vimdoc = "vimdoc"


local content = vim.system({
    convert,
    input,
    format_flag,
    format,
    output_flag,
    vimdoc,
}):wait()


local lines
if type(content.stdout) == "string" then
    lines = vim.split(content.stdout, "\n", { plain = true })
else
    lines = { unpack(content.stdout) }
end

local path = "./tests/camera.txt"
vim.fn.writefile(lines, path)
