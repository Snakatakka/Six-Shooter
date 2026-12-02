Gun = {nil, nil, nil, nil, nil, nil}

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
    if self[chamber] == 0 or '' or false or nil then
        return false
    else
        return true
    end
end