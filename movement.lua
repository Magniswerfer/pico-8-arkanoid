function move_paddle(paddle, screen_width)
    if btn(➡️) then
        paddle.x = min(screen_width - paddle.width, paddle.x + paddle.speed)
    end

    if btn(⬅️) then
        paddle.x = max(0, paddle.x - paddle.speed)
    end
end

function move_ball(ball, paddle)
    if ball.attached then
        -- Keep ball attached to paddle (centered)
        ball.x = paddle.x + paddle.width / 2 - ball.width / 2
        ball.y = paddle.y - ball.height - 1
    else
        -- Move ball normally when launched
        ball.x = ball.x + ball.speed * cos(ball.direction)
        ball.y = ball.y + ball.speed * sin(ball.direction)
    end
end

function set_ball_direction(ball, direction)
    ball.direction = direction
end

function launch_ball(ball)
    if ball.attached then
        ball.attached = false
        -- Launch ball straight up with random variation of +/- 0.05
        local random_variation = (rnd() - 0.5) * 0.1 -- -0.05 to +0.05
        ball.direction = 0.25 + random_variation -- 0.25 is straight up in PICO-8
    end
end