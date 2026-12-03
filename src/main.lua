local parser = require("utils.parser")
local gun = require("gun")

local file = parser:parse("test.shooter")
local g = gun:new()

for i, _ in ipairs(file) do
    local block = parser:read_block(file[i])
    local command = block[1]
    
    if command == "fire" then
        g:fire()
    elseif command == "load " then
        g:load(block[2])
    elseif command == "insert" then
        g:insert()
    elseif command == "index" then
        g:index()
    elseif command == "empty" then
        g:empty()
    end
end