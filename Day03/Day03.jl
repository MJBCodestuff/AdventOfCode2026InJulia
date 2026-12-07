const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? open("example", "r") : open("puzzle", "r")
forest = permutedims(reduce(hcat, [collect(x) for x in split(read(file, String))]))

#display(forest)

function find_tree_coordinates(forest)
    tree_coordinates = []
    for point in eachindex(IndexCartesian(), forest)
        if forest[point] == '#'
            push!(tree_coordinates, point)
        end
    end
    sort!(tree_coordinates, by=(x -> x[1]))
    return tree_coordinates
end

function find_all_squares(forest)
    counter = 0
    tree_coordinates = find_tree_coordinates(forest)
    for coord in tree_coordinates
        point_2_candidates = [x for x in tree_coordinates if (x[1] == coord[1] && x[2] > coord[2])]
        point_3_candidates = [x for x in tree_coordinates if (x[2] == coord[2] && x[1] > coord[1])]
        for p2 in point_2_candidates, p3 in point_3_candidates
            if (CartesianIndex(p3[1], p2[2]) ∈ tree_coordinates) && (abs(coord[2] - p2[2]) == abs(coord[1] - p3[1]))
                counter += 1
            end
        end
    end
    return counter
end


function find_all_squares_in_any_rotation(forest)
    squares = Set()
    tree_coordinates = find_tree_coordinates(forest)
    set_of_tree_coordinates = Set(tree_coordinates)
    for i in eachindex(tree_coordinates)
        pointA = tree_coordinates[i]
        for ii in (i+1):length(tree_coordinates)
            pointB = tree_coordinates[ii]
            ab = pointB-pointA # ab can't be in format (-x, -y) or (-x, y) since we are sequential
            if ab[2] > 0
                ac = (ab[2], -ab[1])
            else
                ac = (abs(ab[2]), abs(ab[1]))
            end
            pointC = pointA + CartesianIndex(ac)
            pointD = pointB + CartesianIndex(ac)
            points = Set([pointA, pointB, pointC, pointD])
            if (all(x -> x ∈ set_of_tree_coordinates, points)) && (points ∉ squares)
                push!(squares, points)
            end
        end
    end
    length(squares)
end

if PART == 1
    println(find_all_squares(forest))
elseif PART == 2
    println(find_all_squares_in_any_rotation(forest))
end