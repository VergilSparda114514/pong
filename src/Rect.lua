Rect = 
{
    x = 0,
    y = 0,

    width = 0,
    heigh = 0,
}

function Rect:new(o)
    o = o or {}

    setmetatable(o, self)
    self.__index = self

    return o
end

function Rect:setPosition(x, y)
    self.x = x or 0
    self.y = y or 0
end

function Rect:setDimensions(w, h)
    self.width = w
    self.height = h
end

function drawRect(rect)
    love.graphics.rectangle("fill", rect.x, rect.y, rect.width, rect.height)
end

function AABBIntersection(a, b)
    return a.x < b.x + b.width and
           b.x < a.x + a.width and
           a.y < b.y + b.height and
           b.y < a.y + a.height
end