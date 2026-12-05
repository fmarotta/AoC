function barcode(l)
    # ignore leading and trailing "?"
    l = strip(l, '?')
    if l == ""
        return 1
    end
    # each letter must be able to repeat every nth character
    for n in 1:length(l)
        s = Set()
        possible = true
        for color in "roygbv"
            probe = Set(mod.(findall(==(color), l), n))
            if length(intersect(s, probe)) > 0
                possible = false
                break
            end
            union!(s, probe)
        end
        if possible
            return n
        end
    end
end

function p1(f)
    ans = 0
    for l in readlines(f)
        ans += barcode(l)
    end
    return ans
end

function p2(f)
    l = join(readlines(f))
    return barcode(l)
end

p1(ARGS[1]) |> println
p2(ARGS[1]) |> println
