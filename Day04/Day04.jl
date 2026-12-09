const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? PART == 1 ? open("example", "r") : open("example2", "r") : open("puzzle", "r")
codes = collect(eachline(file))


# first naive implementation, optimised in get_minimum_instructions_2
function get_minimum_instructions(codes)
    counter = 0
    for code in codes
        for i in eachindex(code)
            # pattern as matrix, every repetition in new line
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
            # check if the new pattern fulfills the requirements, break on the shortest one that does
            newPattern = vec(pattern[1, :])
            if all([code[x] == (repeat(newPattern, convert(Int, ceil(length(code) / i)))[1:length(code)])[x] || code[x] == '?' for x in eachindex(code)])
                counter += length(newPattern)
                break
            end
        end
    end
    counter
end


# using bits for more efficient reshaping and for bitwise comparisons.
# Also without stupidly recalculating the expanded new pattern every time
# gets execution time for puzzle in part 2 down from "not done after 10 minutes on full cpu" to 0.05s
function get_minimum_instructions_2(codes)
    lookup = Dict([
        ('r', 0b0000_0001),
        ('o', 0b0000_0010),
        ('y', 0b0000_0100),
        ('g', 0b0000_1000),
        ('b', 0b0001_0000),
        ('v', 0b0010_0000),
        ('?', 0b0011_1111)
    ])
    counter = 0
    for code in codes
        converted_code = map(x -> get(lookup, x, 0b0), collect(code))
        for i in eachindex(code)
            pattern = transpose(reshape(append!(collect(converted_code), collect(repeat([0b0011_1111], length(converted_code) % i == 0 ? 0 : i - length(converted_code) % i))), i, :))
            for letter_index in eachindex(pattern[1, :])
                if pattern[1, letter_index] == 0b0011_1111
                    for down_index in eachindex(pattern[:, letter_index])
                        pattern[1, letter_index] &= pattern[down_index, letter_index]
                    end
                end
            end
            newPattern = vec(pattern[1, :])
            newPattern_expanded = repeat(newPattern, convert(Int, ceil(length(converted_code) / i)))[1:length(converted_code)]
            if all([converted_code[x] == newPattern_expanded[x] || converted_code[x] == 0b0011_1111 for x in eachindex(converted_code)])
                counter += length(newPattern)
                break
            end
        end
    end
    counter
end


function get_minimum_instructions_as_one_barcode(codes)
    code = replace(foldl(*, codes), "\n" => "")
    #get_minimum_instructions([code])
    get_minimum_instructions_2([code])
end

if PART == 1
    println(get_minimum_instructions_2(codes))
elseif PART == 2
    println(get_minimum_instructions_as_one_barcode(codes))
end