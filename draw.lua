function draw_paddle(paddle)
    -- Flash white when hit
    local paddle_color = paddle.color
    if paddle.flash_timer > 0 then
        paddle_color = 7
        paddle.flash_timer = paddle.flash_timer - 1
    end
    rectfill(paddle.x, paddle.y, paddle.x + paddle.width, paddle.y + paddle.height, paddle_color)
end

function draw_ball(ball)
    -- Draw ball
    rectfill(ball.x, ball.y, ball.x + ball.width - 1, ball.y + ball.height - 1, ball.color)
end

function draw_bricks(bricks)
    for _, brick in ipairs(bricks) do
        -- Only draw active bricks
        if brick.active then
            color(brick.color)
            rectfill(brick.x, brick.y, brick.x + brick.width - 1, brick.y + brick.height - 1)
            
            -- Draw border for multi-hit bricks
            if brick.hits > 1 then
                rect(brick.x, brick.y, brick.x + brick.width - 1, brick.y + brick.height - 1, 0)
            end
        end
    end
end

function draw_hud(score, lives)
    -- Score
    print("score:" .. score, 2, 2, 7)
    
    -- Lives as hearts
    for i = 1, lives do
        print("♥", SCREEN_WIDTH - 2 - (i * 6), 2, 8)
    end
    
    -- Level
    print("lv:" .. get_level(), SCREEN_WIDTH / 2 - 8, 2, 7)
end

function draw_title_screen()
    cls(1)
    
    -- Title
    print("arkanoid", SCREEN_WIDTH / 2 - 20, 40, 7)
    
    -- Instructions
    print("←→ move paddle", SCREEN_WIDTH / 2 - 35, 60, 6)
    print("z  launch ball", SCREEN_WIDTH / 2 - 35, 70, 6)
    print("x  pause", SCREEN_WIDTH / 2 - 20, 80, 6)
    
    -- Start prompt
    if (flr(time() * 2) % 2 == 0) then
        print("press z to start", SCREEN_WIDTH / 2 - 35, 100, 11)
    end
end

function draw_game_over_screen()
    cls(0)
    
    print("game over", SCREEN_WIDTH / 2 - 22, 50, 8)
    print("score:" .. get_score(), SCREEN_WIDTH / 2 - 18, 65, 7)
    
    if (flr(time() * 2) % 2 == 0) then
        print("press z to restart", SCREEN_WIDTH / 2 - 38, 85, 6)
    end
end

function draw_paused_screen()
    rectfill(30, 50, 98, 70, 0)
    rect(30, 50, 98, 70, 7)
    print("paused", SCREEN_WIDTH / 2 - 15, 57, 7)
    print("press x", SCREEN_WIDTH / 2 - 16, 64, 6)
end

function draw_game()
    cls(1)
    
    -- Apply screen shake
    local shake_x, shake_y = get_shake_offset()
    camera(shake_x, shake_y)
    
    -- Draw game objects
    draw_paddle(paddle)
    draw_ball(ball)
    draw_bricks(bricks)
    draw_particles()
    
    -- Reset camera for HUD
    camera()
    
    -- Draw HUD
    draw_hud(get_score(), get_lives())
    
    -- Draw pause overlay if paused
    if get_game_state() == STATE_PAUSED then
        draw_paused_screen()
    end
end