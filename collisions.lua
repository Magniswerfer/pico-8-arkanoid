function ball_moving_down(b)
    if sin(b.direction) > 0 then
        return true
    else
        return false
    end
end

function objects_colliding(obj1, obj2)
    return obj1.x < obj2.x + obj2.width
            and obj1.x + obj1.width > obj2.x
            and obj1.y < obj2.y + obj2.height
            and obj1.y + obj1.height > obj2.y
end

function handle_ball_paddle_collision(ball, paddle)
    -- check if ball and paddle are colliding
    if not objects_colliding(ball, paddle) then
        return
    end

    moving_down = ball_moving_down(ball)

    -- check if ball is moving toward the paddle (downward)
    if not moving_down then
        return
    end

    -- calculate output angle from input angle (reflect vertically)
    ball.direction = 1 - ball.direction

    -- adjust position to prevent sticking
    ball.y = paddle.y - ball.height

    -- increase ball speed slightly on each hit (max speed of 3)
    ball.speed = min(ball.speed + 0.01, 3)
end

function get_collision_side(brick, ball)
    -- find ball center
    local cx = ball.x + ball.width / 2
    local cy = ball.y + ball.height / 2

    -- calculate penetration depth from each side
    local left_dist = cx - brick.x
    local right_dist = (brick.x + brick.width) - cx
    local top_dist = cy - brick.y
    local bottom_dist = (brick.y + brick.height) - cy

    -- get ball velocity direction
    local vx = cos(ball.direction)
    local vy = sin(ball.direction)

    -- find minimum penetration (this is the side that was hit)
    local min_dist = 9999
    local side = "left"

    -- only consider sides that the ball is moving toward
    -- note: ball moving left hits RIGHT side of brick (ball is on right, moves left into brick)
    if vx < 0 and right_dist < min_dist then
        -- ball moving left, can hit right side of brick
        min_dist = right_dist
        side = "right"
    end

    if vx > 0 and left_dist < min_dist then
        -- ball moving right, can hit left side of brick
        min_dist = left_dist
        side = "left"
    end

    if vy < 0 and bottom_dist < min_dist then
        -- ball moving up, can hit bottom side of brick
        min_dist = bottom_dist
        side = "bottom"
    end

    if vy > 0 and top_dist < min_dist then
        -- ball moving down, can hit top side of brick
        min_dist = top_dist
        side = "top"
    end

    return side
end

function check_brick_collision(ball, bricks, increment_score_by)
    -- Only check collisions if ball is not attached to paddle
    if ball.attached then
        return
    end

    for _, brick in ipairs(bricks) do
        -- Skip inactive bricks
        if not brick.active then
            goto continue
        end

        -- Check if ball and brick are colliding
        if objects_colliding(ball, brick) then
            -- Determine which side was hit
            local side = get_collision_side(brick, ball)

            -- Debug: print collision info
            printh("collision! side: " .. side .. " ball.direction: " .. ball.direction)

            -- Reflect ball based on collision side
            if side == "left" or side == "right" then
                -- Horizontal collision - reflect horizontally
                ball.direction = 0.5 - ball.direction

                -- Adjust position to prevent sticking
                if side == "left" then
                    ball.x = brick.x - ball.width - 1
                else
                    -- right
                    ball.x = brick.x + brick.width + 1
                end
            else
                -- Vertical collision (top or bottom) - reflect vertically
                ball.direction = 1 - ball.direction

                -- Adjust position to prevent sticking
                if side == "top" then
                    ball.y = brick.y - ball.height - 1
                else
                    -- bottom
                    ball.y = brick.y + brick.height + 1
                end
            end

            printh("new ball.direction: " .. ball.direction)

            -- Deactivate the brick
            brick.active = false

            increment_score_by(brick.row * 10)

            -- Only process one brick collision per frame to prevent multiple bounces
            break
        end

        ::continue::
    end
end

function check_screen_collision(ball, screen_width, screen_height, reset_score, get_lives, decrement_lives)
    -- Only check collisions if ball is not attached to paddle
    if ball.attached then
        return
    end

    -- Left wall collision
    if ball.x <= 0 then
        ball.direction = 0.5 - ball.direction -- reflect horizontally
        ball.x = 0 -- clamp position to prevent escaping
    end

    -- Right wall collision
    if ball.x >= screen_width - ball.width then
        ball.direction = 0.5 - ball.direction -- reflect horizontally
        ball.x = screen_width - ball.width -- clamp position to prevent escaping
    end

    -- Bottom wall collision (ball lost) - check this BEFORE top bounce
    if ball.y >= screen_height then
        -- Decrement lives
        decrement_lives()
        -- Reset ball to paddle
        ball.attached = true
        -- Position will be set by move_ball function when attached
        return -- exit early to prevent top bounce check
    end

    -- ball hit top edge - bounce
    if ball.y <= 0 then
        moving_down = ball_moving_down(ball)
        if not moving_down then
            ball.direction = 1 - ball.direction
            ball.y = 0 -- clamp position to prevent escaping
        end
    end
end