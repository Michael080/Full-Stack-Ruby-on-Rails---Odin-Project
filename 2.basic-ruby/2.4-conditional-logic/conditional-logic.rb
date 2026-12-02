# truthy & falsy in ruby
# The only false values in Ruby are the values nil and false themselves.
# Everything else is true, including the string "false"
# - 0 == true

# if syntax
has_thumbs = true

if has_thumbs == true
  puts 'game time!'
end
# OR
if has_thumbs
  puts 'game time!'
else
  puts 'grow thumbs foo!'
end


# less than
if 1 < 2
  puts 'math is hard :('
end

# single-line if:
# if only one line of code is to be evaluated w/in the block
# single-line expressions may be more suitable
puts 'math is easy' if 2 > 1


# elseif
has_thumbs = false
has_brain_chip = true

if has_thumbs
  puts 'game time!'
elsif has_brain_chip
  puts 'me gusta brain chips!'
else
  puts 'too bad bout them brain chips...'
end


# booleans
# ===
# ruby doesn't perform type coersion when comparing using, `===`,
# as JS does.
# - checks if certain values fall w/in a range
# - checks if certain values belong to a class
#
# checks if 3 is within the range 1..5
puts (1..5) === 3 # => true
# checks if the regex is contained w/in Guitar
puts /tar/ === "Guitar" # => true
# checks if 4 belongs to the class Integer
puts Integer === 4 # => true
# checks if "stringy" belongs to the class String
puts String === "stringy" # => true

# in cases where objects of the same type `===` behaves as a 
# "normal" equality operator
5 === 5 # => true

# `#eql?` - compares both the value type and the value
5.eql?(5.0) # => false
5.eql?(5) # => true

# `#equal?` - checks if both values are the EXACT same object in memory
# - evaluates true of numbers of the same value
# -  not so for strings as computers can't store strings in the same manner
five = 5
five_v2 = 5
five.equal?(five_v2) # => true

string1 = 'stringy'
string2 = 'stringy'
string1.equal?(string2) # => false


# spaceship operator - returns three numerical values:
# -1: if value on left is less than value on right
# 0: if values are equal
# 1: if value on left is greater than value on right
5 <=> 10 # => -1
10 <=> 10 # => 0
10 <=> 5 # => 1


# logical operators
#
# symbolic vs english forms
# NOTE: the return value of logical operators is ALWAYS the value of the 
# NOTE: operand evaluated last
nil || 42 # => 42
42 && 23  # => 23

nil or 42 # => 42
42 and 23  # => 23
# NOTE: in the above examples the symbolic and english forms are equivalent

# precedence - the english forms have much lower operator precedence
#
# **symbolic** logical operators (highest to lowest)
# | Operator | Description |
# | -------- | ----------- |
# |     !    | logical NOT |
# |    &&    | logical AND |
# |    ||    | logical OR  |
#
# **english form** logical operators (highest to lowest)
# | Operator |  Description   |
# | -------- | -------------- | 
# |    not   | logical NOT    |
# | or, and  | logical OR,NOT |
'thang' || 'wang' && nil  # => 'thang'
'thang' or 'wang' and nil # => nil

# these operators have a purpose that's distinct from the symbolic logical
# operators: they are used as control-flow operators.
#
# the commented line below throws a error where the one which uses the 
# english form operators works "as intended"
#
# line = $stdin.gets || raise "Can't read from STDIN" # ERR => unexpected string literal
line = $stdin.gets or raise "Can't read from STDIN" # SUCCESS
puts "line: #{line}"

# There are many more examples of the use cases for the english form operators
# which can be found [here](https://graceful.dev/episodes/episode-125-and-or/),
# the blog post (below video) has a bunch of examples


# case statements
#
grade = 'F'

did_i_pass = case grade
  when 'A' then 'Good job!'
  when 'D' then 'Dont tell mom'
  # similar to JS: `default`
  else "'YOU SHALL NOT PASS!' - Gandalf"
end

puts "did_i_pass: #{did_i_pass}"

# for more complex code remove `then` and place code on next line
case grade
when 'A' 
  puts 'Good job!'
  future_bank_balance = 5_000_000
when 'D' 
  puts 'Dont tell mom'
  can_i_retire_soon = false
  # similar to JS: `default`
else 
  puts "'YOU SHALL NOT PASS!' - Gandalf"
  fml = true
end


# unless statements - works in the opposite way as an if statement: it only
# processes the code in the block if the expression evaluates to false. 
#
age = 19
unless age < 18
  puts 'Get a job'
end

# this can be placed on one line:
puts 'Get a job' unless age < 18

# w/ add'l else clause:
unless age < 18
  puts 'down w/ that sort of thing :('
else
  puts 'careful now'
end


# ternary operator - the above block can be more succinct using a ternary
#
age < 18 ? 'you have your whole life ahead of you' : 'all grown up'

