function read_puz(f)
    l = readlines(f)
    [l[i][j] for i in eachindex(l), j in eachindex(l[1])]
end

function p1(m)
    ans = 0
    for i in CartesianIndices(m), j in CartesianIndices(m)
        if i == j || m[i] != '#' || m[j] != '#'
            continue
        end
        ri, ci = Tuple(i)
        rj, cj = Tuple(j)
        if abs(ri - rj) != abs(ci - cj) || m[ri, cj] != '#' || m[rj, ci] != '#'
            continue
        end
        ans += 1
    end
    Int(ans/ 4)
end

function p2(m)
    ans = 0
    for i in CartesianIndices(m), j in CartesianIndices(m)
        if i == j || m[i] != '#' || m[j] != '#'
            continue
        end
        dr, dc = Tuple(j - i)
        next = j + CartesianIndex(dc, -dr)
        if !checkbounds(Bool, m, next) || m[next] != '#'
            continue
        end
        next = next + CartesianIndex(-dr, -dc)
        if !checkbounds(Bool, m, next) || m[next] != '#'
            continue
        end
        ans += 1
    end
    Int(ans / 4)
end

puz = read_puz(ARGS[1])
p1(puz) |> println
p2(puz) |> println
