-- Game state management
game_state = STATE_TITLE
level = 1

function set_game_state(state)
    game_state = state
end

function get_game_state()
    return game_state
end

function get_level()
    return level
end

function increment_level()
    level = level + 1
end

function reset_level()
    level = 1
end

-- Check if all bricks are destroyed
function check_level_complete(bricks)
    for _, brick in ipairs(bricks) do
        if brick.active then
            return false
        end
    end
    return true
end

function start_new_game()
    reset_score()
    set_lives(INITIAL_LIVES)
    reset_level()
    set_game_state(STATE_PLAYING)
end

function handle_level_complete()
    increment_level()
    
    -- Increase ball speed slightly for next level
    if ball.speed < BALL_MAX_SPEED then
        ball.speed = min(ball.speed + 0.2, BALL_MAX_SPEED)
    end
    
    -- Reset ball to paddle
    reset_ball_to_paddle(ball)
    
    -- Generate new brick grid
    bricks = generate_brick_grid(brick)
    
    -- Play victory sound
    sfx(5)
end

