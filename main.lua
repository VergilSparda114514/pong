require "src/Rect"
require "src/Input"
require "src/Text"

function math.clamp(x, min, max)
    return math.min(math.max(x, min), max)
end

function love.load()
    love.window.setTitle("pong")
    love.window.setMode(2560, 1440)

    WIDTH = love.graphics.getWidth()
    HEIGHT = love.graphics.getHeight()

    BALL_SIZE = 50
    PADDLE_LENGTH = 300

    ball = Rect:new{ speed = 1000, dx = 1, dy = 1 }
    ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)
    ball:setDimensions(BALL_SIZE, BALL_SIZE)

    leftPaddle = Rect:new{ speed = ball.speed * 0.75, score = 0 }
    leftPaddle:setPosition(BALL_SIZE, (HEIGHT - PADDLE_LENGTH) * 0.5)
    leftPaddle:setDimensions(BALL_SIZE, PADDLE_LENGTH)
    
    rightPaddle = Rect:new{ speed = ball.speed * 0.75, score = 0 }
    rightPaddle:setPosition(WIDTH - BALL_SIZE * 2, (HEIGHT - PADDLE_LENGTH) * 0.5)
    rightPaddle:setDimensions(BALL_SIZE, PADDLE_LENGTH)

    bounceSound = love.audio.newSource("sfx/bounce.wav", "static")
    scoreSound = love.audio.newSource("sfx/score.wav", "static")
end

function love.update(deltaTime)
    local nx = ball.x + ball.dx * ball.speed * deltaTime
    local ny = ball.y + ball.dy * ball.speed * deltaTime

    if nx < 0 then
        rightPaddle.score = rightPaddle.score + 1
        ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)

        love.audio.play(scoreSound)
    elseif nx >= WIDTH - BALL_SIZE then
        leftPaddle.score = leftPaddle.score + 1
        ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)

        love.audio.play(scoreSound)
    else
        ball.x = nx
    end

    if ny < 0 or ny >= HEIGHT - BALL_SIZE then
        ball.dy = -ball.dy

        love.audio.play(bounceSound)
    else
        ball.y = ny
    end

    if AABBIntersection(ball, leftPaddle) then
        ball.dx = 1

        love.audio.play(bounceSound)
    elseif AABBIntersection(ball, rightPaddle) then
        ball.dx = -1

        love.audio.play(bounceSound)
    end

    leftPaddle.y = math.clamp(leftPaddle.y + getAxis("w", "s") * leftPaddle.speed * deltaTime, 0, HEIGHT - PADDLE_LENGTH)
    rightPaddle.y = math.clamp(rightPaddle.y + getAxis("up", "down") * rightPaddle.speed * deltaTime, 0, HEIGHT - PADDLE_LENGTH)
end

function love.draw()
    love.graphics.clear(0x18/255, 0x18/255, 0x18/255, 1)

    NET_SEGMENT_COUNT = 51
    NET_SEGMENT_WIDTH = 5
    NET_SEGMENT_LENGTH = HEIGHT / NET_SEGMENT_COUNT

    love.graphics.setLineWidth(NET_SEGMENT_WIDTH)

    for i=1,NET_SEGMENT_COUNT do
        if i % 2 == 1 then
            love.graphics.line(WIDTH * 0.5, (i - 1) * NET_SEGMENT_LENGTH, WIDTH * 0.5, i * NET_SEGMENT_LENGTH)
        end
    end
    
    drawRect(leftPaddle)
    drawRect(rightPaddle)
    drawRect(ball)

    FONT_SIZE = 30

    drawNumber(leftPaddle.score, WIDTH * 0.5 - 2 * (tostring(leftPaddle.score):len() + 1) * BALL_SIZE, BALL_SIZE, FONT_SIZE)
    drawNumber(rightPaddle.score, WIDTH * 0.5 + 2 * BALL_SIZE, BALL_SIZE, FONT_SIZE)
end