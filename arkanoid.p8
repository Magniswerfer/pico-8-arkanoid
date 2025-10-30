pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
#include constants.lua
#include objects.lua
#include draw.lua
#include movement.lua
#include collisions.lua
#include score.lua
#include lives.lua

function handle_game_over()
    reset_score()
    set_lives(INITIAL_LIVES)
    bricks = generate_brick_grid(brick)
end

function handle_input()
    -- Check for Z key to launch ball
    if btnp(BUTTON_Z) then
        launch_ball(ball)
    end
end

function _init()
    bricks = generate_brick_grid(brick)
end

function _update60()
    -- Movement
    move_paddle(paddle, SCREEN_WIDTH)
    move_ball(ball, paddle)

    -- Collisions
    check_screen_collision(ball, SCREEN_WIDTH, SCREEN_HEIGHT)
    handle_ball_paddle_collision(ball, paddle)
    check_brick_collision(ball, bricks, increment_score_by)

    -- Input
    handle_input()

    -- Game over check
    if get_lives() <= 0 then
        handle_game_over()
    end
end

function _draw()
    cls()
    draw_paddle(paddle)
    draw_ball(ball)
    draw_bricks(bricks)
    draw_state(get_score(), get_lives())
end
