# next - keyword which skips rest of current iteration
 
i = 0

loop do
  i += 2
  if i == 4
    next
  end
  puts i
  if i == 10
    break
  end
end
# => 2, 6, 8, 10


# blocks, as w/ any other block in ruby, passed to loop introduce
# new scope. 
#
# a variable initialized outside the block can be accessed w/in the
# loop, however, from outside the block, variables can't be accessed
# that were initialized w/in the block

# scope issue example:
loop do
  x = 42
  break
end

# puts x # ERROR => x not in scope

# demonstration of access to outer scope:
x = 42

loop do
  puts x # => 42
  x = 2
  break
end

puts x  # value can be changed w/in loop-block => 2

# NOTE: another key difference between while loops and loops is that
#       a while loop does not have its own scope, the body of the loop
#       is the same as the context which it is declared in
x = 0
while x < 5
  y = x * x
  x += 1
end

puts y # in a `loop` would not be accessible => 16


# do-while loops: ruby has no built-in semantic for this so it has to 
# be implemented using a loop and break to emulate this behavior
#
# the key motive for implementing this logic is for cases where you
# want a loop that runs at least once regardless of the state of
# the condition being tested
loop do
  puts 'Want that again?'
  answer = gets.chomp
  if answer != 'y'
    break
  end
end

# same behavior using a while loop
while true
  puts 'Want that again (via while):'
  puts 'Please answer with anything, Imma desperate robot:'
  answer = gets.chomp
  # if answer.is_a(String)
  if answer != 'y'
    break
  end
end


# for - these loops have the advantage of there not being a risk of
# getting stuck in an infinite loop as they are set to run on a 
# finite number of spec'd elements
x = 3

for i in 1..x do
  puts "x - i: #{x - i}"
end

# countdown via loop over array
array = [1, 2, 3, 4]

for i in array.reverse do
  puts i
end

puts 'done!'

# implement a for loop using while
iterator = array.length

while iterator >= 0
  puts "#{array[iterator]}"
  iterator -= 1
end


# each
names = ['Bob', 'Joe', 'Steve', 'Janice', 'Susan', 'Helen']

names.each { |name| puts name }

# NOTE: a note on blocks: there are two kinds of blocks, single line
# (denoted by {} curly braces), and multi-line (denoted by do/end)

# multi-line example:
names = ['Bob', 'Joe', 'Steve', 'Janice', 'Susan', 'Helen']
x = 1

names.each do |name|
  puts "#{x}. #{name}" # print numbered list of names =>
  x += 1
end
