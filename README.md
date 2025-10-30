# PICO-8 Arkanoid

A classic Arkanoid/Breakout-style game built for the PICO-8 fantasy console. Break all the bricks with your ball while keeping it from falling off the screen!

![PICO-8](https://img.shields.io/badge/PICO--8-v0.2.4-ff004d?style=flat-square)

## ✨ Recent Updates

The codebase has been **refactored for better maintainability and readability**:
- 📦 **Constants extracted**: All configuration centralized in `constants.lua`
- 🔧 **Helper functions**: Complex logic broken into small, reusable functions
- 🧹 **Cleaner code**: Removed hardcoded values and debug statements
- 📚 **Better organization**: Main game loop simplified with dedicated helper functions
- 🎯 **Improved readability**: Descriptive function names like `center_on_paddle()`, `reflect_vertical()`

## 🎮 Game Overview

Control a paddle to bounce a ball and destroy a colorful grid of bricks. Each brick broken adds to your score, with higher rows worth more points. Try to clear all bricks without losing all your lives!

### Features

- **Progressive Difficulty**: Ball speed increases slightly with each paddle hit (up to 3x base speed)
- **Lives System**: Start with 3 lives - lose one each time the ball falls off the bottom
- **Scoring System**: Row-based scoring (higher rows = more points, 10-60 points per brick)
- **Smooth Physics**: 60 FPS update rate for fluid gameplay
- **Smart Collision Detection**: Advanced side-detection algorithm for realistic ball bouncing
- **Color-Coded Bricks**: 6 rows of differently colored bricks (96 total)

## 🕹️ Controls

| Input | Action |
|-------|--------|
| ⬅️ Left Arrow | Move paddle left |
| ➡️ Right Arrow | Move paddle right |
| Z Button | Launch ball from paddle |

## 🚀 How to Run

### Option 1: PICO-8 Console
1. Open PICO-8
2. Navigate to the cart directory
3. Load the cart: `load arkanoid.p8`
4. Run the game: `run`

### Option 2: Direct Launch
1. Open `arkanoid.p8` directly in PICO-8

## 📁 Project Structure

The codebase is organized into modular Lua files for maintainability:

```
pico-8-arkanoid/
├── arkanoid.p8          # Main cart file with game loop
├── constants.lua        # Game constants and configuration
├── objects.lua          # Game object definitions (paddle, ball, bricks)
├── movement.lua         # Movement logic for paddle and ball
├── collisions.lua       # Collision detection and physics
├── draw.lua             # Rendering functions
├── score.lua            # Score management system
└── lives.lua            # Lives management system
```

### File Descriptions

#### `arkanoid.p8`
Main PICO-8 cartridge file containing:
- Module includes (loads all Lua files in order)
- **`_init()`**: Initializes brick grid
- **`_update60()`**: 60 FPS game loop handling movement, collisions, input, and game over
- **`_draw()`**: Renders all game elements
- **`handle_game_over()`**: Resets game state when lives reach 0
- **`handle_input()`**: Processes player input (Z key for launching ball)

#### `constants.lua`
Centralized configuration file containing:
- **Screen dimensions**: `SCREEN_WIDTH`, `SCREEN_HEIGHT` (128x128)
- **Button codes**: `BUTTON_Z`, `BUTTON_RIGHT`, `BUTTON_LEFT`
- **Direction constants**: `DIRECTION_UP`, `DIRECTION_REFLECT_HORIZONTAL`, `DIRECTION_REFLECT_VERTICAL`
- **Ball constants**: `BALL_START_SPEED` (2), `BALL_MAX_SPEED` (3), `BALL_SPEED_INCREMENT` (0.01)
- **Game state**: `INITIAL_LIVES` (3), `SCORE_PER_ROW` (10)
- **Brick grid layout**: `BRICK_COLS` (16), `BRICK_ROWS` (6), `BRICK_GAP`, positions
- **Color palette**: `BRICK_COLORS` array (PICO-8 colors 8-15)

#### `objects.lua`
Defines game entities using constants:
- **Paddle**: 20x4 pixels, speed 2, starts at bottom center
- **Ball**: 2x2 pixels, uses `BALL_START_SPEED`, angular direction system, starts attached
- **Brick**: 7x3 pixels template
- **`generate_brick_grid()`**: Creates 96 bricks using constants for layout and colors

#### `movement.lua`
Refactored movement system with helper functions:
- **`center_on_paddle()`**: Positions ball centered on paddle when attached
- **`calculate_launch_direction()`**: Returns launch angle with random variation (±0.05)
- **`move_paddle()`**: Horizontal movement using button constants
- **`move_ball()`**: Handles both attached and launched states
- **`launch_ball()`**: Detaches ball and sets initial direction

#### `collisions.lua`
Comprehensive collision system with helper functions:
- **Direction helpers**:
  - `ball_moving_down()`: Checks ball's vertical direction
  - `reflect_horizontal()`: Calculates horizontal reflection
  - `reflect_vertical()`: Calculates vertical reflection
- **Position helpers**:
  - `clamp_ball_position()`: Prevents ball from escaping screen bounds
  - `adjust_ball_outside_brick()`: Positions ball outside brick to prevent sticking
- **Core collision functions**:
  - `objects_colliding()`: AABB collision detection
  - `handle_ball_paddle_collision()`: Reflects ball off paddle with speed boost
  - `get_collision_side()`: Determines which brick side was hit using velocity and distance
  - `check_brick_collision()`: Handles brick collisions with proper reflection and scoring
  - `check_screen_collision()`: Wall collisions and life loss on bottom edge

#### `draw.lua`
Rendering functions:
- **`draw_paddle()`**: Rectangle fill for paddle
- **`draw_ball()`**: Small square for ball
- **`draw_bricks()`**: Only draws active bricks with color coding
- **`draw_state()`**: HUD displaying score and lives

#### `score.lua`
Score management with getter/setter pattern:
- Initial score: 0
- Brick scoring: `row * 10` (10-60 points, higher rows worth more)
- Functions: `get_score()`, `set_score()`, `increment_score_by()`, `reset_score()`

#### `lives.lua`
Lives management:
- Initial lives: 3
- Functions: `get_lives()`, `set_lives()`, `increment_lives()`, `decrement_lives()`

## 🎯 Game Mechanics

### Ball Physics
- **Direction System**: Uses PICO-8's angular system (0-1 represents full circle, clockwise)
  - 0.25 = straight up
  - 0.75 = straight down
  - 0.0/0.5 = horizontal
- **Speed**: Starts at 2, increases by 0.01 per paddle hit (max 3.0)
- **Launch**: Ball launches with slight randomization (±0.05 angle) for variety

### Collision Reflection
- **Vertical surfaces** (top/bottom): `direction = 1 - direction`
- **Horizontal surfaces** (left/right): `direction = 0.5 - direction`
- Position correction prevents ball from getting stuck inside objects

### Scoring System
Bricks are worth different points based on their row:
- Row 1 (top): 60 points
- Row 2: 50 points
- Row 3: 40 points
- Row 4: 30 points
- Row 5: 20 points
- Row 6 (bottom): 10 points

**Maximum possible score**: 2,880 points (96 bricks × average 30 points)

### Game Over & Reset
- Game over occurs when lives reach 0
- Automatic reset: score resets to 0, lives reset to 3, all bricks regenerate
- Ball reattaches to paddle for next launch

## 🔧 Technical Details

### Display
- Screen resolution: 128x128 pixels
- Update rate: 60 FPS (`_update60`)
- Clear screen each frame for clean rendering

### Brick Grid Layout
Configurable via `constants.lua`:
- Grid: `BRICK_ROWS` (6) × `BRICK_COLS` (16) = 96 bricks
- Brick size: 7×3 pixels (defined in `objects.lua`)
- Gap: `BRICK_GAP` (1 pixel)
- Start position: (`BRICK_START_X`: 1, `BRICK_START_Y`: 8) - leaves space for HUD
- Total width: 16 × (7 + 1) - 1 = 127 pixels (perfect fit!)

### Color Palette
Bricks use PICO-8 colors defined in `BRICK_COLORS` array:
- Row 1 (top): Color 8 (red)
- Row 2: Color 9 (orange)
- Row 3: Color 10 (yellow)
- Row 4: Color 11 (green)
- Row 5: Color 12 (blue)
- Row 6 (bottom): Color 13 (indigo)

### Code Quality
- Clean, well-organized codebase with helper functions
- Constants extracted for easy tweaking and balancing
- No magic numbers - all values named and documented
- Consistent code style throughout

## 🎨 Code Organization Philosophy

The project follows a **modular architecture** with clean code principles:
- **Separation of concerns**: Rendering, physics, state management in separate modules
- **Single responsibility**: Each module has one clear purpose
- **Constants extraction**: All magic numbers centralized in `constants.lua`
- **Helper functions**: Complex logic broken into small, reusable functions
- **Getter/setter pattern**: Global state (score, lives) accessed through functions
- **No tight coupling**: Modules communicate through well-defined interfaces
- **Readability**: Descriptive function names like `center_on_paddle()`, `reflect_horizontal()`
- **Easy to maintain**: Change constants in one place, helpers make code self-documenting

## 🐛 Known Behaviors

- Ball speed increases by 0.01 per paddle hit until max speed (3.0) is reached
- Only one brick collision processed per frame (prevents multiple bounces)
- Ball cannot be launched while already in motion (must be attached to paddle)
- Position adjustment helpers prevent edge cases where ball might clip through objects
- Game automatically resets when all lives are lost

## 📝 Future Enhancement Ideas

With the clean, modular codebase, these features would be straightforward to add:

### Gameplay Enhancements
- [ ] Power-ups (multi-ball, wider paddle, slower ball, sticky paddle)
- [ ] Multiple difficulty levels (adjustable via constants)
- [ ] Brick durability (some bricks require multiple hits)
- [ ] Special bricks (indestructible, explosive, bonus points)
- [ ] Combo system (bonus points for consecutive hits)

### Visual & Audio
- [ ] Particle effects on brick destruction
- [ ] Sound effects for collisions and scoring
- [ ] Background music
- [ ] Screen shake on impacts
- [ ] Ball trails

### Progression & Persistence
- [ ] High score persistence (using PICO-8's cartdata)
- [ ] Level progression with different brick patterns
- [ ] Menu system (title screen, pause, game over)
- [ ] Level editor

The constants-based architecture makes balancing and tweaking these features much easier!

## 📄 License

This project is open source and available for modification and learning purposes.

## 🙏 Credits

Built with ❤️ using [PICO-8](https://www.lexaloffle.com/pico-8.php) by Lexaloffle Games.

---

*Enjoy breaking bricks! 🎮🧱*

