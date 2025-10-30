function draw_paddle(paddle)
    rectfill(paddle.x, paddle.y, paddle.x + paddle.width, paddle.y + paddle.height, paddle.color)
end

function draw_ball(ball)
    rectfill(ball.x, ball.y, ball.x + ball.width - 1, ball.y + ball.height - 1, ball.color)
end

function draw_bricks(bricks, screen_width, screen_height)
    for _, brick in ipairs(bricks) do
        -- Only draw active bricks
        if brick.active then
            color(brick.color)
            rectfill(brick.x, brick.y, brick.x + brick.width - 1, brick.y + brick.height - 1)
        end
    end
end

function draw_state(score, lives)
    print("Score: " .. score .. " Lives: " .. lives, 0, 0)
end