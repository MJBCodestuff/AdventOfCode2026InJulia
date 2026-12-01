using Pkg
Pkg.add("StatsBase")
using StatsBase
const TESTING = parse(Bool, ARGS[1])
file = TESTING ? open("example", "r") : open("puzzle", "r")
data = [parse(Int, x) for x in collect(eachline(file))]


function get_prod_of_three_most_common(data::Vector{Int})
    most_common = []
    for i in 1:3
        push!(most_common, StatsBase.mode(data))
        filter!(x -> x ∉ most_common, data)
    end
    return prod(most_common)
end


function get_prod_of_three_least_common(data::Vector{Int})
    c_map = countmap(data)
    least_common = []
    for i in 1:3
        push!(least_common, argmin(c_map))
        filter!(x -> first(x) ∉ least_common, c_map)
    end
    return prod(least_common)
end

println(get_prod_of_three_most_common(copy(data)))
println(get_prod_of_three_least_common(copy(data)))