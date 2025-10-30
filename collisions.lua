-- Direction helper functions
function ball_moving_down(b)
    return sin(b.direction) > 0
end

function reflect_horizontal(direction)
    return DIRECTION_REFLECT_HORIZONTAL - direction
end

function reflect_vertical(direction)
    return DIRECTION_REFLECT_VERTICAL - direction
end

-- Position adjustment helper functions
function clamp_ball_position(ball, screen_width, screen_height)
    ball.x = max(0, min(screen_width - ball.width, ball.x))
    ball.y = max(0, min(screen_height - ball.height, ball.y))
end

function adjust_ball_outside_brick(ball, brick, side)
    if side == "left" then
        ball.x = brick.x - ball.width - ATTACHED_BALL_OFFSET
    elseif side == "right" then
        ball.x = brick.x + brick.width + ATTACHED_BALL_OFFSET
    elseif side == "top" then
        ball.y = brick.y - ball.height - ATTACHED_BALL_OFFSET
    else
        -- bottom
        ball.y = brick.y + brick.height + ATTACHED_BALL_OFFSET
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

    -- Calculate where ball hit paddle (0 = left edge, 1 = right edge)
    local ball_center = ball.x + ball.width / 2
    local paddle_center = paddle.x + paddle.width / 2
    local hit_position = (ball_center - paddle_center) / (paddle.width / 2)
    
    -- Clamp to -1 to 1 range
    hit_position = max(-1, min(1, hit_position))
    
    -- Calculate new direction based on hit position (REVERSED)
    -- Center hit: straight up (0.25)
    -- Left edge: angled RIGHT (0.25 + PADDLE_MAX_ANGLE)
    -- Right edge: angled LEFT (0.25 - PADDLE_MAX_ANGLE)
    ball.direction = DIRECTION_UP - (hit_position * PADDLE_MAX_ANGLE)

    -- adjust position to prevent sticking
    ball.y = paddle.y - ball.height

    -- increase ball speed slightly on each hit
    ball.speed = min(ball.speed + BALL_SPEED_INCREMENT, BALL_MAX_SPEED)
    
    -- Flash the paddle
    paddle.flash_timer = PADDLE_FLASH_DURATION
    
    -- Sound effect (sfx 0)
    sfx(0)
end

function get_collision_side(brick, ball)
    -- Calculate ball center and velocity
    local ball_center_x = ball.x + ball.width / 2
    local ball_center_y = ball.y + ball.height / 2
    local vx = cos(ball.direction)
    local vy = sin(ball.direction)

    -- Calculate distances from ball center to each brick side
    local dist_left = ball_center_x - brick.x
    local dist_right = (brick.x + brick.width) - ball_center_x
    local dist_top = ball_center_y - brick.y
    local dist_bottom = (brick.y + brick.height) - ball_center_y

    -- Determine collision side based on velocity and minimum distance
    -- Ball moving left can hit right side, ball moving right can hit left side
    -- Ball moving up can hit bottom side, ball moving down can hit top side
    local min_dist = dist_left
    local side = "left"

    if vx < 0 and dist_right < min_dist then
        min_dist = dist_right
        side = "right"
    elseif vx > 0 and dist_left < min_dist then
        min_dist = dist_left
        side = "left"
    end

    if vy < 0 and dist_bottom < min_dist then
        min_dist = dist_bottom
        side = "bottom"
    elseif vy > 0 and dist_top < min_dist then
        min_dist = dist_top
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

            -- Reflect ball based on collision side
            if side == "left" or side == "right" then
                -- Horizontal collision - reflect horizontally
                ball.direction = reflect_horizontal(ball.direction)
            else
                -- Vertical collision (top or bottom) - reflect vertically
                ball.direction = reflect_vertical(ball.direction)
            end

            -- Adjust position to prevent sticking
            adjust_ball_outside_brick(ball, brick, side)

            -- Damage the brick
            brick.hits = brick.hits - 1
            
            if brick.hits <= 0 then
                -- Brick destroyed
                brick.active = false
                increment_score_by(brick.row * SCORE_PER_ROW)
                
                -- Create particles
                spawn_brick_particles(brick.x + brick.width / 2, 
                                     brick.y + brick.height / 2, 
                                     brick.color)
                
                -- Sound effect (sfx 1)
                sfx(1)
            else
                -- Brick damaged - keep same color, just show border
                -- Sound effect (sfx 2)
                sfx(2)
            end
            
            -- Screen shake
            start_shake()

            -- Only process one brick collision per frame to prevent multiple bounces
            break
        end

        ::continue::
    end
end

function check_screen_collision(ball, screen_width, screen_height)
    -- Only check collisions if ball is not attached to paddle
    if ball.attached then
        return
    end

    -- Left wall collision
    if ball.x <= 0 then
        ball.direction = reflect_horizontal(ball.direction)
        -- Add tiny random variation to prevent infinite horizontal loops
        ball.direction = ball.direction + (rnd(0.02) - 0.01)
        ball.x = 0
        sfx(3) -- wall bounce sound
    end

    -- Right wall collision
    if ball.x >= screen_width - ball.width then
        ball.direction = reflect_horizontal(ball.direction)
        -- Add tiny random variation to prevent infinite horizontal loops
        ball.direction = ball.direction + (rnd(0.02) - 0.01)
        ball.x = screen_width - ball.width
        sfx(3) -- wall bounce sound
    end

    -- Bottom wall collision (ball lost) - check this BEFORE top bounce
    if ball.y >= screen_height then
        -- Decrement lives
        decrement_lives()
        -- Reset ball to paddle with speed reset
        reset_ball_to_paddle(ball)
        -- Position will be set by move_ball function when attached
        sfx(4) -- life lost sound
        return -- exit early to prevent top bounce check
    end

    -- ball hit top edge - bounce
    if ball.y <= 0 then
        if not ball_moving_down(ball) then
            ball.direction = reflect_vertical(ball.direction)
            ball.y = 0
            sfx(3) -- wall bounce sound
        end
    end
end