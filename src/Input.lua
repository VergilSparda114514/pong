function getAxis(pos, neg)
    local value = 0

    if love.keyboard.isDown(pos) then value = value - 1 end
    if love.keyboard.isDown(neg) then value = value + 1 end

    return value
end