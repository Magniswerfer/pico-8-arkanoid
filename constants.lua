-- Game constants
SCREEN_WIDTH = 128
SCREEN_HEIGHT = 128

-- Button codes
BUTTON_Z = 4
BUTTON_X = 5
BUTTON_RIGHT = 1
BUTTON_LEFT = 0

-- Game states
STATE_TITLE = 0
STATE_PLAYING = 1
STATE_GAME_OVER = 2
STATE_VICTORY = 3
STATE_PAUSED = 4

-- Direction constants (PICO-8 uses 0-1 range for full circle)
DIRECTION_UP = 0.25
DIRECTION_REFLECT_HORIZONTAL = 0.5
DIRECTION_REFLECT_VERTICAL = 1.0

-- Ball constants
BALL_START_SPEED = 1.5
BALL_MAX_SPEED = 2.5
BALL_SPEED_INCREMENT = 0.01
ATTACHED_BALL_OFFSET = 1

-- Paddle influence on ball direction
PADDLE_MAX_ANGLE = 0.15  -- Maximum angle deviation from vertical

-- Game state constants
INITIAL_LIVES = 3
SCORE_PER_ROW = 10

-- Brick grid constants
BRICK_COLS = 16
BRICK_ROWS = 6
BRICK_GAP = 1
BRICK_START_X = 1
BRICK_START_Y = 8

-- Brick colors and hit points
BRICK_COLORS = { 8, 9, 10, 11, 12, 13, 14, 15 }
BRICK_HIT_COLORS = { 2, 2, 2, 2, 5, 5, 5, 5 }  -- Colors when damaged

-- Visual effects
SHAKE_DURATION = 4
SHAKE_INTENSITY = 1
PADDLE_FLASH_DURATION = 6
PARTICLE_LIFETIME = 20
PARTICLE_COUNT = 8

-- Paddle constants
PADDLE_WIDTH = 18