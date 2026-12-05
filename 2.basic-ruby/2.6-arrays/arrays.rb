# arrays.rb
#
# for reference don't forget wealth of info  in docs:
# https://docs.ruby-lang.org/en/3.4/Array.html

# creation
# via literal
nums = [1, 2, 3, 4]

# via Array method
Array.new          # => []
# OR
Array(nil)

Array.new(3)       # => [nil, nil, nil]
Array.new(3, 7)    # => [7, 7, 7]
Array.new(3, true) # => [true, true, true]
# using range
Array(1..10)       # => [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# named example
six_9s = Array.new(6, 9)


# accessing arrays
strings = ["This", "is", "a", "small", "array"]
strings[0] # => This

# access end 
strings[-1] # => array
strings[-2] # => small

# first/last
strings.first    # => This
strings.first(2) # returns first 2 elems => This

strings.last    # => array
strings.last(2) # returns last 2 elems => array


# adding elems
# via push/shovel
strings.push("ish") # push to end =>
# multiple elems
strings.push("that", "can", "grow")

# via << (shovel operator)
strings << "forever"

# removing elems
strings = ["diamonds", "are", "forever"]
strings.pop # remove last elem => "forever"

# shift & unshift - used to add & remove elems at the beginning of an
# array
# unshift - adds elems to beginning of array & returns that array (similar
# to push)
strings.unshift("some") # add 1 to beginning of array => [1, ...]
puts strings # => [some, diamonds, are]
puts
# shift - removes first elem and returns that elem (similar to pop)
strings.shift # removes first elem from strings ALSO returns that elem -
# `strings` == `strings` - first elem 
puts strings # => [diamonds, are]


# adding / subtracting arrays
a = [1, 2]
b = [3, 4]

c = a + b # => [1, 2, 3, 4]
puts "\nc: #{c}"

# OR via concat:
c = a.concat(b) # same as previous example =>

# To find the difference between two arrays, you can subtract them using
# -. This method returns a copy of the first array, removing any elements
# that appear in the second array.
[1, 1, 1, 2, 2, 3, 4] - [1, 4]  # => [2, 2, 3]


# other common array methods
[].empty?             # => true
[[]].empty?           # => false
[1].empty?            # => true

[1, 2].length         # => 2

[1, 2, 3].reverse     # => [3, 2, 1]

[1, 2, 3].include?(3) # => true

[1, 2, 3].join        # returns joined as string => "123"
[1, 2, 3].join("-")   # => "1-2-3"
