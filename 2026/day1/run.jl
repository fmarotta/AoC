ans(counts) = prod(parse.(Int, counts))

function solve(inp)
    counts  = Dict()
    for l in eachline(inp)
        counts[l] = get(counts, l, 0) + 1
    end
    sorted_counts = sort(keys(counts), lt=(x, y) -> counts[x] > counts[y])
    println(ans(sorted_counts[begin:begin+2]))
    println(ans(sorted_counts[end-2:end]))
end

solve(ARGS[1])
