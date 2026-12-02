const STATES = "roygbv"

function readpuzzle(f)
    replace(collect(readline(f)), reverse.(pairs(STATES))...)
end

function p1(puzzle)
    cur = 0
    for next in puzzle
        while true
            cur += 1
            if mod(cur, length(STATES)) == next - 1
                break
            end
        end
    end
    return cur
end

function p2(puzzle)
    cur = 0
    samples = Set(collect(eachindex(puzzle)))
    while length(samples) > 0
        maxsample = 0
        maxdist = 0
        for sample in samples
            dist = 0
            while true
                dist += 1
                if mod(cur + dist, length(STATES)) == puzzle[sample] - 1
                    break
                end
            end
            if dist > maxdist
                maxdist = dist
                maxsample = sample
            end
        end
        cur += maxdist
        pop!(samples, maxsample)
    end
    return cur
end

const puzzle = readpuzzle(ARGS[1])
p1(puzzle) |> println
p2(puzzle) |> println
