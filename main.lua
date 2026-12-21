require "src/Rect"
require "src/Input"
require "src/Text"
require "src/Math"

function love.load()
    love.window.setTitle("pong")
    love.window.setMode(1980, 1080)

    WIDTH = love.graphics.getWidth()
    HEIGHT = love.graphics.getHeight()

    BALL_SIZE = math.ceil(WIDTH * 0.02)
    PADDLE_LENGTH = BALL_SIZE * 6
    PADDLE_TURN_SPEED = 3
    PADDDLE_PADDING = 3

    ball = Rect:new{ speed = math.hypot(WIDTH, HEIGHT), dx = 1, dy = 1 }
    ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)
    ball:setDimensions(BALL_SIZE, BALL_SIZE)

    leftPaddle = Rect:new{ speed = ball.speed, score = 0, velocity = 0 }
    leftPaddle:setPosition(PADDDLE_PADDING * BALL_SIZE, (HEIGHT - PADDLE_LENGTH) * 0.5)
    leftPaddle:setDimensions(BALL_SIZE, PADDLE_LENGTH)
    
    rightPaddle = Rect:new{ speed = ball.speed, score = 0, velocity = 0 }
    rightPaddle:setPosition(WIDTH - BALL_SIZE * (PADDDLE_PADDING + 1), (HEIGHT - PADDLE_LENGTH) * 0.5)
    rightPaddle:setDimensions(BALL_SIZE, PADDLE_LENGTH)

    bounceSound = love.audio.newSource("sfx/bounce.wav", "static")
end

function love.update(deltaTime)
    local normalized = math.hypot(ball.dx, ball.dy)

    local nx = ball.x + ball.dx / normalized * ball.speed * deltaTime
    local ny = ball.y + ball.dy / normalized * ball.speed * deltaTime

    if nx < 0 then
        rightPaddle.score = rightPaddle.score + 1
        ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)

        love.audio.play(love.audio.newSource("sfx/score.wav", "static"))
    elseif nx >= WIDTH - BALL_SIZE then
        leftPaddle.score = leftPaddle.score + 1
        ball:setPosition(WIDTH * 0.5, HEIGHT * 0.5)

        love.audio.play(love.audio.newSource("sfx/score.wav", "static"))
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
        if leftPaddle.velocity ~= 0 then ball.dy = math.max(math.abs(leftPaddle.velocity), 0.25) * math.sign(leftPaddle.velocity) end

        love.audio.play(bounceSound)
    elseif AABBIntersection(ball, rightPaddle) then
        ball.dx = -1
        if rightPaddle.velocity ~= 0 then ball.dy = math.max(math.abs(rightPaddle.velocity), 0.25) * math.sign(rightPaddle.velocity) end

        love.audio.play(bounceSound)
    end

    local left = getAxis("w", "s")
    local right = getAxis("up", "down")

    leftPaddle.y = math.clamp(leftPaddle.y + left  * leftPaddle.speed * deltaTime, 0, HEIGHT - PADDLE_LENGTH)
    if left ~= 0 then leftPaddle.velocity = math.lerp(leftPaddle.velocity, left, deltaTime * PADDLE_TURN_SPEED) else leftPaddle.velocity = 0 end
    
    rightPaddle.y = math.clamp(rightPaddle.y + right * rightPaddle.speed * deltaTime, 0, HEIGHT - PADDLE_LENGTH)
    if right ~= 0 then rightPaddle.velocity = math.lerp(rightPaddle.velocity, right, deltaTime * PADDLE_TURN_SPEED) else rightPaddle.velocity = 0 end
end

function love.draw()
    love.graphics.clear(0x18 / 255, 0x18 / 255, 0x18 / 255, 1)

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

    FONT_SIZE = BALL_SIZE * 0.6

    drawNumber(leftPaddle.score, WIDTH * 0.5 - 2 * (tostring(leftPaddle.score):len() + 1) * BALL_SIZE, BALL_SIZE, FONT_SIZE)
    drawNumber(rightPaddle.score, WIDTH * 0.5 + 2 * BALL_SIZE, BALL_SIZE, FONT_SIZE)
end