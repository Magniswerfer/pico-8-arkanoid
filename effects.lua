-- Particle system
particles = {}

function spawn_brick_particles(x, y, color)
    for i = 1, PARTICLE_COUNT do
        local angle = rnd(1)
        local speed = 0.5 + rnd(1)
        add(particles, {
            x = x,
            y = y,
            vx = cos(angle) * speed,
            vy = sin(angle) * speed,
            color = color,
            life = PARTICLE_LIFETIME
        })
    end
end

function update_particles()
    for p in all(particles) do
        p.x = p.x + p.vx
        p.y = p.y + p.vy
        p.life = p.life - 1
        
        -- Gravity effect
        p.vy = p.vy + 0.1
        
        if p.life <= 0 then
            del(particles, p)
        end
    end
end

function draw_particles()
    for p in all(particles) do
        pset(p.x, p.y, p.color)
    end
end

-- Screen shake
shake_timer = 0

function start_shake()
    shake_timer = SHAKE_DURATION
end

function update_shake()
    if shake_timer > 0 then
        shake_timer = shake_timer - 1
    end
end

function get_shake_offset()
    if shake_timer > 0 then
        return rnd(SHAKE_INTENSITY * 2) - SHAKE_INTENSITY,
               rnd(SHAKE_INTENSITY * 2) - SHAKE_INTENSITY
    end
    return 0, 0
end

-- Ball trail
ball_trail = {}

function update_ball_trail(ball)
    -- Only add trail when ball is moving
    if not ball.attached then
        add(ball_trail, {
            x = ball.x + ball.width / 2,
            y = ball.y + ball.height / 2,
            life = 5
        })
        
        -- Limit trail length
        while #ball_trail > 10 do
            deli(ball_trail, 1)
        end
    else
        ball_trail = {}
    end
    
    -- Update trail
    for t in all(ball_trail) do
        t.life = t.life - 1
        if t.life <= 0 then
            del(ball_trail, t)
        end
    end
end

function draw_ball_trail()
    for t in all(ball_trail) do
        local alpha = t.life / 5
        if alpha > 0.5 then
            pset(t.x, t.y, 7)
        elseif alpha > 0.25 then
            pset(t.x, t.y, 6)
        end
    end
end

