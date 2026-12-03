const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? open("example", "r") : open("puzzle", "r")
forest = permutedims(reduce(hcat, [collect(x) for x in split(read(file, String))]))

display(forest)



function find_all_squares(forest)
    counter = 0
    tree_coordinates = []
    for point in eachindex(IndexCartesian(), forest)
        if forest[point] == '#'
            push!(tree_coordinates, point)
        end
    end
    sort!(tree_coordinates, by=(x -> x[1]))
    for coord in tree_coordinates
        point_2_candidates = [x for x in tree_coordinates if (x[1] == coord[1] && x[2] > coord[2])]
        point_3_candidates = [x for x in tree_coordinates if (x[2] == coord[2] && x[1] > coord[1])]
        for p2 in point_2_candidates, p3 in point_3_candidates
            if (p3[1], p2[2]) ∈ tree_coordinates
                counter += 1
            end
        end
        @show point_2_candidates
        @show point_3_candidates
    end
    return counter
end


if PART == 1
    println(find_all_squares(forest))
elseif PART == 2
end