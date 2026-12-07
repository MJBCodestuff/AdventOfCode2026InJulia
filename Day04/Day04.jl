const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? open("example", "r") : open("puzzle", "r")
codes = collect(eachline(file))

function get_minimum_instructions(codes)
    counter = 0
    for code in codes
        for i in eachindex(code)
            # pattern als matrix, jede widerholung untereinander
            pattern = permutedims(reshape(append!(collect(code), collect(repeat("?", length(code) % i == 0 ? 0 : i - length(code) % i))), i, :))
            for letter_index in eachindex(pattern[1, :])
                if pattern[1, letter_index] == '?'
                    for down_index in eachindex(pattern[:, letter_index])
                        if pattern[down_index, letter_index] != '?'
                            pattern[1, letter_index] = pattern[down_index, letter_index]
                            break
                        end
                    end
                end
            end

            # check if the pattern fits on the vector, get the minimum pattern length


        end
    end
end


if PART == 1
    println(get_minimum_instructions(codes))
elseif PART == 2
end