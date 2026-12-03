
function distance_traveled(robot_program::AbstractString)::Int64
    pattern=Iterators.Stateful(Iterators.cycle("roygbv"))
    distance=0
    for target in robot_program
        skipped=0
        while true
            color=peek(pattern)
            if color==target && skipped!=0
                break
            end
            skipped+=1
            iterate(pattern)
        end
        distance+=skipped
    end
    distance
end

distance_traveled(chomp(read("02-12/input.txt",String))) 