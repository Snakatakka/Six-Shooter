local parser = require("utils.parser")
local tokenizer = require("utils.tokenizer")
local gun = require("gun")

local f = parser:parse("test.shooter")

for i, _ in ipairs(f) do
    local tokenized = tokenizer:tokenize(f[i])
    local command = tokenized[1]
    print(i .. ". command: " .. command)
end