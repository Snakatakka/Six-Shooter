local Tokenizer = {}

function Tokenizer:tokenize(str)
    return Split(str, "\"")
end

function Split(str, delimiter) -- I shamelessly stole this code #THANKYOUOPENSOURCE
    local return_table = {}
    for k, v in string.gmatch(str, "([^" .. delimiter .. "]+)") 
    do
        return_table[#return_table+1] = k
    end
    return return_table
end

return Tokenizer