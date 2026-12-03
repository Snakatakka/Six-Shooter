local Parser = {}

function Parser:parse(filename)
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

function Parser:read_block(str)
    return self:Split(str, "\"")
end

function Parser:starts_with(str, start)
    return string.sub(str, 1, #start) == start
end

function Parser:ends_with(str, start)
    return string.sub(str, -#start) == start
end

function Parser:Split(str, delimiter) -- I shamelessly stole this code #THANKYOUOPENSOURCE
    local return_table = {}
    for k, v in string.gmatch(str, "([^" .. delimiter .. "]+)") 
    do
        return_table[#return_table+1] = k
    end
    return return_table
end


return Parser