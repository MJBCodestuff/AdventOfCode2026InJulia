const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? open("example", "r") : open("puzzle", "r")
pattern = Iterators.Stateful(Iterators.cycle("roygbv"))
program = read(file, String)

lookup = Dict(
    'r' => 1,
    'v' => 2,
    'b' => 3,
    'g' => 4,
    'y' => 5,
    'o' => 6
)


function get_distance(program)
    distance = 0
    popfirst!(pattern)
    for destination in program
        distance += 1
        while popfirst!(pattern) != destination
            distance += 1
        end
    end
    return distance
end

if PART == 1
    println(get_distance(program))
elseif PART == 2
    println(get_distance(sort(collect(program), by=(x -> lookup[x]))))
end
