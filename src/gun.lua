Gun = {nil, nil, nil, nil, nil, nil}
Instance = nil
Indexer = 1

function Gun:new() -- This uses a singleton design pattern for reasons
    if Instance == nil then
        local o = {}
        setmetatable(o, self)
        self.__index = self
        Instance = o
    end

    return Instance
end

function Gun:fire()
    if self[Indexer] ~= nil then
        print(self[Indexer])
    end
    self[Indexer] = nil
end

function Gun:insert()
    local v = io.read()
    self:load(v)
end

function Gun:load(value)
    self[Indexer] = value
end

function Gun:eval()
    if self[Indexer] then
        return true
    end

    return false
end

function Gun:empty()
    self[Indexer] = nil
end

function Gun:index()
    Indexer = Indexer + 1
    if Indexer >= 7 then
        Indexer = 1
    end
end

function Gun:fan()
    for i=1,6 do
        self:fire()
        self:index()
    end
end

return Gun