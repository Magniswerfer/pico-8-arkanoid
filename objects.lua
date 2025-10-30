local paddle = {
    x = 53,
    y = 124,
    width = PADDLE_WIDTH,
    height = 4,
    speed = 2,
    color = 7,
    flash_timer = 0
}

local ball = {
    x = 0, -- will be set by paddle position
    y = 0, -- will be set by paddle position
    width = 2,
    height = 2,
    direction = 0, -- angle in PICO-8 (0-1, percent of unit circle, clockwise)
    speed = BALL_START_SPEED,
    attached = true, -- ball starts attached to paddle
    color = 7
}

local brick = {
    width = 7,
    height = 3,
    color = 8,
    active = true
}

function generate_brick_grid(brick_template)
    local bricks = {}
    -- BRICK_COLS bricks with BRICK_GAP pixel gap fits nicely in SCREEN_WIDTH
    for row = 0, BRICK_ROWS - 1 do
        for col = 0, BRICK_COLS - 1 do
            -- Top 2 rows (rows 0-1) are multi-hit bricks
            local max_hits = (row < 2) and 2 or 1
            local brick = {
                x = BRICK_START_X + col * (brick_template.width + BRICK_GAP),
                y = BRICK_START_Y + row * (brick_template.height + BRICK_GAP),
                -- Row number decreases from top to bottom (1-6)
                row = BRICK_ROWS - row,
                col = col,
                width = brick_template.width,
                height = brick_template.height,
                color = BRICK_COLORS[row + 1],
                active = brick_template.active,
                max_hits = max_hits,
                hits = max_hits
            }
            bricks[#bricks + 1] = brick
        end
    end
    return bricks
end