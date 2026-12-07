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


print "\n-------------------------------------------------------------\n\n"
#
puts "Exercises"
#
print "\n1. Below we have given you an array and a number. Write a program
   that checks to see if the number appears in the array.\n\n"
arr = [1, 3, 5, 7, 9, 11]
number = 3

puts arr.include?(number) # => true

puts
puts "-------------------------------------------------------------"
puts
puts "2. What will the following programs return? What is the value of arr
    after each?"
puts

# 2.1
arr = ["b", "a"]
arr = arr.product(Array(1..3)) # arr * [1, 2, 3]
arr.first.delete(arr.first.last)
arr # => [["b"] ["b", 2] ["b", 3] ["a", 1] ["a", 2] ["a", 3]]


# 2.2
arr = ["b", "a"]

arr = arr.product([Array(1..3)]) # arr * [[1..3]]
arr # => [["b", [1, 2, 3]], ["a", [1, 2, 3]]]

arr.first.delete(arr.first.last)
arr # => [["b"], ["a", [1, 2, 3]]]

puts
puts "-------------------------------------------------------------"
puts

puts "3. How do you return the word 'example' from the following array?"

arr = [["test", "hello", "world"],["example", "mem"]]
arr[1][0] # => example

puts
puts "-------------------------------------------------------------"
puts

puts "4. What does each method return in the following example?"

arr = [15, 7, 18, 5, 12, 8, 5, 1]

# 1. 
puts arr.index(5) # => 3

# 2. 
# arr.index[5] # => ERROR

# 3.
arr[5] # => 8

puts
puts "-------------------------------------------------------------"
puts

puts "5. What is the value of a, b, and c in the following program?"

string = "Welcome to America!"
a = string[6] # => e
b = string[11] # => A
c = string[19] # => nil

puts
puts "-------------------------------------------------------------"
puts

puts "6. You run the following code..."
puts

names = ['bob', 'joe', 'susan', 'margaret']

puts "names['margaret'] = 'jody' # =>"
puts

puts "TypeError: no implicit conversion of String into Integer
  from (irb):2:in `[]='
  from (irb):2
  from /Users/username/.rvm/rubies/ruby-2.5.3/bin/irb:12:in `<main>'"
puts

puts "Answer: Ruby is expecting an integer value for the index as 
  opposed to `..['margaret']`, in the error message ruby is indicating
  that it detects a string and also that it does not implicitly convert
  strings to ints."
puts "The Solution: if trying to replace the value `'margaret'` w/ 
   `'jody'`, use `pop` method then add element to array via `push`:"
puts

names.pop
names.push('jody')

puts
puts "-------------------------------------------------------------"
puts

puts "7. Use the each_with_index method to iterate through an array
   of your creation that prints each index and value of the array."
puts

array = ['uno', 'dos', 'tres']

array.each_with_index { |value, index| puts "#{index}: #{value}" }

puts
puts "-------------------------------------------------------------"
puts

puts "8. Write a program that iterates over an array and builds a
   new array that is the result of incrementing each value in the
   original array by a value of 2. You should have two arrays at the
   end of this program, The original array and the new array you've
   created. Print both arrays to the screen using the p method
   instead of puts."
puts

array_1 = [1, 2, 3]

array_2 = array_1.map { |val| val + 2 }
p "array_1: #{array_1}, array_2: #{array_2}"
