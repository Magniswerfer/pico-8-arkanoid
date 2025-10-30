function center_on_paddle(ball, paddle)
    ball.x = paddle.x + paddle.width / 2 - ball.width / 2
    ball.y = paddle.y - ball.height - ATTACHED_BALL_OFFSET
end

function calculate_launch_direction()
    -- Launch ball straight up with random variation of +/- 0.05
    local random_variation = (rnd() - 0.5) * 0.1
    -- -0.05 to +0.05
    return DIRECTION_UP + random_variation
end

function move_paddle(paddle, screen_width)
    if btn(BUTTON_RIGHT) then
        paddle.x = min(screen_width - paddle.width, paddle.x + paddle.speed)
    end

    if btn(BUTTON_LEFT) then
        paddle.x = max(0, paddle.x - paddle.speed)
    end
end

function move_ball(ball, paddle)
    if ball.attached then
        -- Keep ball attached to paddle (centered)
        center_on_paddle(ball, paddle)
    else
        -- Move ball normally when launched
        ball.x = ball.x + ball.speed * cos(ball.direction)
        ball.y = ball.y + ball.speed * sin(ball.direction)
    end
end

function launch_ball(ball)
    if ball.attached then
        ball.attached = false
        ball.direction = calculate_launch_direction()
        ball.speed = BALL_START_SPEED
    end
end

function reset_ball_to_paddle(ball)
    ball.attached = true
    ball.speed = BALL_START_SPEED
end