local score = 0

function get_score()
    return score
end

function set_score(value)
    score = value
end

function increment_score()
    score = score + 1
end

function increment_score_by(value)
    score = score + value
end

function reset_score()
    score = 0
end