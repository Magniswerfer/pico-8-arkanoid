local paddle = {
    x = 53,
    y = 124,
    width = 20,
    height = 4,
    speed = 2,
    color = 7,
    side = 0 -- 0 for left side, 1 for right side
}

local ball = {
    x = 0, -- will be set by paddle position
    y = 0, -- will be set by paddle position
    width = 2,
    height = 2,
    direction = 0, -- angle in PICO-8 (0-1, percent of unit circle, clockwise)
    speed = 2,
    attached = true, -- ball starts attached to paddle
    color = 7
}

local brick = {
    width = 7,
    height = 3,
    color = 8,
    active = true
}

local colors = { 8, 9, 10, 11, 12, 13, 14, 15 }

function generate_brick_grid(brick_template)
    local bricks = {}
    local start_x = 1
    local start_y = 8
    local gap = 1
    -- 16 bricks of width 7 with 1 pixel gap = 127 pixels (fits nicely in 128)
    for row = 0, 5 do
        for col = 0, 15 do
            local brick = {
                x = start_x + col * (brick_template.width + gap),
                y = start_y + row * (brick_template.height + gap),
                row = abs(5 - row) + 1, --  0-5 -> 5-0 + 1 = 6-1
                col = col,
                width = brick_template.width,
                height = brick_template.height,
                color = colors[row + 1],
                active = brick_template.active
            }
            bricks[#bricks + 1] = brick
        end
    end
    return bricks
end