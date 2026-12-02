Gun = {nil, nil, nil, nil, nil, nil}
Instance = nil

function Gun:new() -- This uses a singleton design pattern for reasons
    if Instance == nil then
        local o = {}
        setmetatable(o, self)
        self.__index = self
        Instance = o
    end

    return Instance
end

function Gun:fire(chamber)
    if self[chamber] ~= nil then
        print(self[chamber])
    end
    self[chamber] = nil
end

function Gun:load(chamber, value)
    self[chamber] = value
end

function Gun:eval(chamber)
    if self[chamber] then
        return true
    end

    return false
end

