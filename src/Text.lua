digits = 
{
    [0] = {{1,1,1}, {1,0,1}, {1,0,1}, {1,0,1}, {1,1,1}},
    [1] = {{0,0,1}, {0,0,1}, {0,0,1}, {0,0,1}, {0,0,1}},
    [2] = {{1,1,1}, {0,0,1}, {1,1,1}, {1,0,0}, {1,1,1}},
    [3] = {{1,1,1}, {0,0,1}, {1,1,1}, {0,0,1}, {1,1,1}},
    [4] = {{1,0,1}, {1,0,1}, {1,1,1}, {0,0,1}, {0,0,1}},
    [5] = {{1,1,1}, {1,0,0}, {1,1,1}, {0,0,1}, {1,1,1}},
    [6] = {{1,1,1}, {1,0,0}, {1,1,1}, {1,0,1}, {1,1,1}},
    [7] = {{1,1,1}, {0,0,1}, {0,0,1}, {0,0,1}, {0,0,1}},
    [8] = {{1,1,1}, {1,0,1}, {1,1,1}, {1,0,1}, {1,1,1}},
    [9] = {{1,1,1}, {1,0,1}, {1,1,1}, {0,0,1}, {1,1,1}},
}

function drawDigit(digit, x, y, size)
    for iy,row in ipairs(digits[digit]) do
        for ix,cell in ipairs(row) do
            if cell ~= 0 then
                love.graphics.rectangle("fill", x + (ix - 1) * size, y + (iy - 1) * size, size, size)
            end
        end
    end
end

function drawNumber(n, x, y, size)
    local str = tostring(n)
    
    for i=1,str:len() do
        drawDigit(tonumber(str:sub(i, i)), x + (i - 1) * 4 * size, y, size)
    end
end