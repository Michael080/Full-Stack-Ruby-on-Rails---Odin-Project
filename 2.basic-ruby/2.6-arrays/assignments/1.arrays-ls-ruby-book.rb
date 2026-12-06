nums = [1, 2, 3]

# pop - this method "mutates the caller" (caller is object used to call method)
#
# returns 3 while ALSO modifying array
nums.pop # => 3
nums # mutated w/out reassignment => [1, 2]

# NOTE: other methods mutate the caller such as:
# - push / <<

# NOTE: IMPORTANT! mutation is not just a change in value, it means that the 
# caller object itself is mutated:
nums = [1, 2, 3]
new_nums = nums

nums.pop # => 3
# You might not expect that `new_nums` has been affected?!
nums # => [1, 2]
new_nums # ALSO MUTATED! => [1, 2]

# push vs <<
# - push can take multiple arguments 
# - << can take only one *work around via chaining*
nums.push(3, 4)
nums << 5
# << chaining
nums << 6 << 7


# map - iterates over an array applying a block to each element of the array
# and returns a new array with those results
nums = [1, 2, 3]
nums.map { |num| num**2 } # nums unchanged but method returns => [1, 4, 9]

# NOTE: map DOES NOT mutate the caller, use assignment/reassignment 
nums # unchanged => [1, 2, 3]

nums = nums.map { |num| num**2 }
nums # => [1, 4, 9]

# NOTE: use bang ! operator instead of assignment/reassignment
nums.map! { |num| num**2 }


# collect - alias of map which does exact same thing


# delete_at - removes element @ spec'd index
nums = [1, 2, 3]
nums.delete_at(1) # => 2
nums # => [1, 3]

# delete - to delete a known value
my_pets = ["cat", "dog", "bird", "cat", "snake"]

my_pets.delete("cat") # delete instance/s of "cat" =>  "cat"
my_pets # => ["dog", "bird", "snake"]


# uniq - deletes any duplicate values from array
b = [1, 1, 2, 2, 3, 3, 4, 4]

# uniq returns a "unique" array & doesn't mutate the caller
b = b.uniq # => [1, 2, 3, 4]
# OR use `!` to run destructively
b.uniq! # modify b => [1 , 2, 3, 4]


# other array iterators
#
# select - iterates over an array and returns a new array that includes any
# items that return true to the expression provided
# NOTE: does not mutate the caller
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] 

# use bang! to perform destructively
numbers.select! { |number| number > 4 } # => [5, 6, 7, 8, 9, 10]
puts
numbers.select do |number| 
  puts "number: #{number}"
   number > 4 
end 


# nested arrays
# 3 nested arrays
teams = [['Joe', 'Steve'], ['Frank', 'Molly'], ['Dan', 'Sara']]

# access 2nd nested array
teams[1] # => [Frank, Molly]

# iterate over the nested arrays
teams.each do |arr|
  puts "\nrow: #{arr}\n"
end

puts

# iterate over the elems w/in the nested arrays
teams.each do |row|
  puts "row: #{row}\n"
  row.each do |elem|
    puts "elem: #{elem}"
  end
end


# array equality via `==`
# - compares values & order
arr_uno = [1, 2]
arr_dos = [2, 3]
arr_one = [1, 2]

arr_uno == arr_dos # => false
arr_uno == arr_one # => true


# common array methods
#
# include? - checks to see if the argument given is included in the array
arr_uno.include?(1) # => true

# flatten - convert nested array to one-dimensional array
a = [1, 2, [3, 4]]
a.flatten! # w/ bang! => [1, 2, 3, 4]

# each_index - passes the index of the element into the block and you may
# do as you please with it. The original array is returned.
a = [6, 7, 8]

a.each_index { |i| puts i } # => 0 1 2

# each_with_index - gives us the ability to manipulate both the value
# and the index by passing in two parameters to the block of code
a = [1, 2, 3, 4, 5]

# Note |value, index|
a.each_with_index { |value, index| puts "#{index}: #{value}" } # =>
# 0: 1
# 1: 2
# 2: 3
# 3: 4
# 4: 5

# sort - orders array of numbers/strings (ascending) *does not mutate caller*
a = [3, 1, 2] # =>
a.sort!  # w/ !bang => [1, 2, 3]

# product - used to combine two arrays in an interesting way. It returns an
# array that is a combination of all elements from all arrays.
a = [1, 2, 3]
b = [4, 5]

a.product(b) # => [[1, 4], [1, 5], [2, 4], [2, 5], [3, 4], [3, 5]]


# each vs map - each loop over objects via an enumerator
# - each => original array
# - map  => returns new array containing values returned by block
