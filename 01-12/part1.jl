occurrences=Dict{Int,Int}()
for line in eachline("01-12/input.txt")
    label=parse(Int,line)
    frequency=get(occurrences,label,0)
    occurrences[label]=frequency+1
end
prod(first,partialsort!(collect(occurrences),1:3,by=last,rev=true))
