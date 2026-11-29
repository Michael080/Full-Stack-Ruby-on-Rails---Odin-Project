# variables.rb

puts "`gets` method - get user input and assign to variable"
puts "Enter name:"
# name = gets.chomp # chomp is not required, but removes carriage return from input
name = gets

puts name + " is coo'" # this line w/out .chomp would be broken by carriage return
puts "hello #{name}" # this line will work w/ or w/out .chomp


puts "-------------------------------------------------------"
puts
puts "var scope & method definitions"
puts

name = 'bob johnson'

# methods have "self-contained scope", local variables (in Ruby terminology) behave
# similarly to block-scoped variables defined using `let` in javascript
# BUT method definitions ARE NOT blocks
def print_name(first_name, last_name)
  name = first_name + ' ' + last_name
  puts name
end

print_name 'duck', 'schmuck' # => duck schmuck
puts name                    # `print_name` can't access global scope => bob johnson


puts "-------------------------------------------------------"
puts
puts "variable scope and blocks"
puts

# both forEach examples can access `total` which wouldn't be
# true if called from w/in a method
total = 0
[1, 2, 3].each { |number| total += number }
puts total # 6

total = 0
[1, 2, 3].each do |number|
  # `number` is not accessible to the outer scope
  total += number
end
puts total # 6
# NOTE: `do...end` are identical to `{...}` w/ the exception that 
# NOTE  this is not true in `for`/`while` loops

# another example
a = 5

3.times do |n|
  a = 3
end

puts "a: #{a}" # a => 3

# for loop example 
arr = [1, 2, 3] # array only for the purpose of running loop

for i in arr do
  b = 5         # a is initialized here
end

puts b          # b is accessible as for-loop not a block => 5


puts "-------------------------------------------------------"
puts
puts "variable types"
puts

# constants - values which are meant to be constant. 
# - Unlike other langs ruby does allow their modification
# - Can't be declared w/in methods
CONSTANT = 'thang'

# global - global variables are meant to be available throughout
# an app
# - override all scope boundaries
$var = 'think globally'

# class - are accessible by instances of your class, as well as
# the class itself
# - Use when a variable that each instance of a class doesn't 
# require its own value for
# - Must be initialized at the class level outside of method
# definitions
@@instances = 0

# instance - are available throughout the current instance of the 
# parent class.
# - Can cross some scope boundaries, but not all.
@instance = 1

# local - most common variables
# - Obey ALL scope boundaries
local_var = 'think locally'
