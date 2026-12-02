local parser = {}

function parser:parse(filename)
    local file = io.open(filename, "r")
    if not file then
        error("File could not be found.")
    end

    local lines = {}
    local i = 1
    for line in file:lines() do
        table.insert(lines, i, line)
        i = i + 1
    end
    file:close()
    return lines
end

return parser