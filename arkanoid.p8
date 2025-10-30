pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
#include constants.lua
#include objects.lua
#include effects.lua
#include gamestate.lua
#include draw.lua
#include movement.lua
#include collisions.lua
#include score.lua
#include lives.lua

function handle_game_over()
    set_game_state(STATE_GAME_OVER)
end

function handle_input_title()
    if btnp(BUTTON_Z) then
        start_new_game()
        bricks = generate_brick_grid(brick)
    end
end

function handle_input_playing()
    -- Check for Z key to launch ball
    if btnp(BUTTON_Z) then
        launch_ball(ball)
    end
    
    -- Check for X key to pause
    if btnp(BUTTON_X) then
        set_game_state(STATE_PAUSED)
    end
end

function handle_input_paused()
    if btnp(BUTTON_X) then
        set_game_state(STATE_PLAYING)
    end
end

function handle_input_game_over()
    if btnp(BUTTON_Z) then
        start_new_game()
        bricks = generate_brick_grid(brick)
    end
end

function _init()
    bricks = generate_brick_grid(brick)
    set_game_state(STATE_TITLE)
end

function _update60()
    local state = get_game_state()
    
    -- Title screen
    if state == STATE_TITLE then
        handle_input_title()
        return
    end
    
    -- Game over screen
    if state == STATE_GAME_OVER then
        handle_input_game_over()
        return
    end
    
    -- Paused
    if state == STATE_PAUSED then
        handle_input_paused()
        return
    end
    
    -- Playing state
    if state == STATE_PLAYING then
        -- Movement
        move_paddle(paddle, SCREEN_WIDTH)
        move_ball(ball, paddle)

        -- Collisions
        check_screen_collision(ball, SCREEN_WIDTH, SCREEN_HEIGHT)
        handle_ball_paddle_collision(ball, paddle)
        check_brick_collision(ball, bricks, increment_score_by)

        -- Input
        handle_input_playing()
        
        -- Update effects
        update_particles()
        update_shake()

        -- Check for level complete
        if check_level_complete(bricks) then
            handle_level_complete()
        end

        -- Game over check
        if get_lives() <= 0 then
            handle_game_over()
        end
    end
end

function _draw()
    local state = get_game_state()
    
    if state == STATE_TITLE then
        draw_title_screen()
    elseif state == STATE_GAME_OVER then
        draw_game_over_screen()
    elseif state == STATE_PLAYING or state == STATE_PAUSED then
        draw_game()
    end
end
