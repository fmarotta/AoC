"""
Simulate the pressing of 1 button
"""
function press1(s, btn)
    if startswith(btn, "*")
        s * parse(Int, btn[2:end])
    elseif startswith(btn, "/")
        fld(s, parse(Int, btn[2:end]))
    elseif occursin("->", btn)
        a, b = split(btn, "->")
        parse(Int, replace(string(s), a => b))
    elseif btn == "oct"
        parse(Int, string(s, base=8))
    elseif btn == "bksp"
        parse(Int, string(0, s)[1:end-1])
    else
        parse(Int, string(s, btn))
    end
end

"""
Extend the set of all reachable numbers

Starting from every possible number in the set, find the numbers that can be
reached by pressing any of the buttons once.
"""
function press(start, btns)
    finish = copy(start)
    for btn in btns
        for s in start
            push!(finish, press1(s, btn))
        end
    end
    return finish
end

function p1(buttons)
    reachable = Set([0])
    for npress in 1:3
        reachable = press(reachable, buttons)
    end
    return sum(reachable)
end

function p2(buttons)
    start = nothing
    finish = Set([0])
    while start != finish
        start = finish
        finish = press(start, buttons)
        filter!(x -> length(string(x)) <= 4, finish)
    end
    return sum(finish)
end

# ARGS[1] is the path to the input file
const buttons = split(replace(readline(ARGS[1]), "[" => "", "]" => ""))
p1(buttons) |> println
p2(buttons) |> println
