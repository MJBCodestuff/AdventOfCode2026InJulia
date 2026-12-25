using Pkg
Pkg.add("Combinatorics")
using Combinatorics

const TESTING = parse(Bool, ARGS[1])
const PART = parse(Int, ARGS[2])
file = TESTING ? open("example", "r") : open("puzzle", "r")
buttons = split(replace(read(file, String), "[" => "", "]" => ""))

function get_possible_combinations_with_max_three(buttons)
    possible_combinations = Set([[x] for x in buttons])
    combinations = collect(Combinatorics.with_replacement_combinations(buttons, 2))
    permutations = []
    for combination in combinations
        push!(permutations, collect(Combinatorics.permutations(combination)))
    end
    union!(possible_combinations, Set(reduce(vcat, permutations)))
    combinations = collect(Combinatorics.with_replacement_combinations(buttons, 3))
    permutations = []
    for combination in combinations
        push!(permutations, collect(Combinatorics.permutations(combination)))
    end
    union!(possible_combinations, reduce(vcat, permutations))
    return (sort(collect(possible_combinations), by=length))
end

function modify_result_via_instruction(result, instruction)
    if instruction[1] == '*'
        multiplier = parse(Int, instruction[2:length(instruction)])
        result *= multiplier
    elseif instruction[1] == '/'
        divisor = parse(Int, instruction[2:length(instruction)])
        result = convert(Int, floor(result / divisor))
    elseif occursin("->", instruction)
        result_as_string = string(result)
        A = instruction[1:(findfirst(x->x=='-', instruction)-1)]
        B = instruction[(findfirst(x->x=='>', instruction)+1):length(instruction)]
        result_as_string = replace(result_as_string, A => B)
        result = parse(Int, result_as_string)
    elseif instruction[1] == 'o'
        result = parse(Int, string(result, base=8))
    elseif instruction[1] == 'b'
        current_digits = digits(result)
        popfirst!(current_digits)
        result = isempty(current_digits) ? 0 : sum(current_digits[k]*10^(k-1) for k in eachindex(current_digits))
    else
        result = result == 0 ? parse(Int, instruction) : parse(Int, string(result) * instruction)
    end
    return result
end

function get_sum_of_all_possible_numbers_for_3_buttons(buttons)
    possible_combinations = get_possible_combinations_with_max_three(buttons)
    results = Set{Int}([0])
    for combination in possible_combinations
        result = 0
        for instruction in combination
            # possible instructions
            result = modify_result_via_instruction(result, instruction)
        end
        push!(results, result)
    end
    sum(collect(results))
end


function get_sum_of_all_possible_numbers_with_max_4_digits(buttons)
    results = Set{Int}()
    temp = Set{Int}([0])
    while !issetequal(temp, results)
        union!(results, temp)
        for nr in results
            for button in buttons
                workingNr = modify_result_via_instruction(nr, button)
                if workingNr <= 9999
                    push!(temp, workingNr)
                end
            end
        end
    end
    return sum(results)
end



if PART == 1
    println(get_sum_of_all_possible_numbers_for_3_buttons(buttons))
elseif PART == 2
    println(get_sum_of_all_possible_numbers_with_max_4_digits(buttons))
end