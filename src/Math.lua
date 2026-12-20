function math.clamp(x, min, max)
    return math.min(math.max(x, min), max)
end

function math.lerp(a, b, t)
    return a + (b - a) * t
end

function math.sign(x)
    if x < 0 then return -1 else return 1 end
end

function math.hypot(x, y)
    return math.sqrt(x * x + y * y)
end