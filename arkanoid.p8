pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
#include objects.lua
#include draw.lua
#include movement.lua
#include collisions.lua
#include score.lua
#include lives.lua

screen_width = 128
screen_height = 128

function _init()
    bricks = generate_brick_grid(brick)
end

function _update60()
    move_paddle(paddle, screen_width)
    move_ball(ball, paddle)
    check_screen_collision(ball, screen_width, screen_height, reset_score, get_lives, decrement_lives)
    handle_ball_paddle_collision(ball, paddle)
    check_brick_collision(ball, bricks, increment_score_by)

    -- Check for Z key to launch ball
    if btnp(4) then
        -- Z key
        launch_ball(ball)
    end

    if get_lives() <= 0 then
        reset_score()
        set_lives(3)
        bricks = generate_brick_grid(brick)
    end
end

function _draw()
    cls()
    draw_paddle(paddle)
    draw_ball(ball)
    draw_bricks(bricks)
    draw_state(get_score(), get_lives())
end
