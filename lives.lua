local lives = INITIAL_LIVES

function get_lives()
    return lives
end

function set_lives(value)
    lives = value
end

function increment_lives()
    lives = lives + 1
end

function decrement_lives()
    lives = lives - 1
end