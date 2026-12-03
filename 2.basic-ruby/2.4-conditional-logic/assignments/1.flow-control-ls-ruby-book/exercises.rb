# exercises.rb
#
puts
puts "1. Write down whether the following expressions return true or false.
  Then type the expressions into irb to see the results."
puts

(32 * 4) >= 129                                             # => false
false != !true                                              # => false
# 4 is truthy but NOT equivalent to true
true == 4                                                   # => true
false == (847 == '847')
# NOTE: as long as one expression evaluates as true then this expression
# NOTE: will return true
(!true || (!(100 / 5) == 20) || ((328 / 4) == 82)) || false # => true


puts
puts '---------------------------------------------------------------------'
puts

puts "2. Write a method that takes a string as an argument. The method should
  return a new, all-caps version of the string, only if the string is
  longer than 10 characters. Example: change 'hello world' to 
  'HELLO WORLD'. (Hint: Ruby's String class has a few methods that would
  be helpful. Check the Ruby Docs!)" 
puts

def ten_longer_big_uns (string)
  min_length = (string.length > 10) ? true : false  
  if min_length
    string.upcase
  end
end

long_enough ='llongerThan'

puts "ten_longer_big_uns(long_enough): #{ten_longer_big_uns(long_enough)}"

puts
puts '---------------------------------------------------------------------'
puts

puts "3. Write a program that takes a number from the user between 0 and
   100 and reports back whether the number is between 0 and 50, 51 and 100,
   or above 100."
puts

def number_range(number) 
  case 
  when number <= 50
   puts '0 - 50'
  when number >= 51 && number <= 100
    puts '51 - 100'
  else
    puts '100+'
  end
end

number_range 10
number_range 60
number_range 101

puts
puts '---------------------------------------------------------------------'
puts

puts "4. What will each block of code below print to the screen? Write your
   answer on a piece of paper or in a text editor and then run each block of
   code to see if you were correct."
puts

puts "Snippet 1: => 'FALSE'"
puts '----------'
'4' == 4 ? puts("TRUE") : puts("FALSE")


puts "Snippet 2: => 'Did you get it right?'"
puts '----------'
x = 2
if ((x * 3) / 2) == (4 + 4 - x - 3)
  puts "Did you get it right?"
else
  puts "Did you?"
end


puts "Snippet 3: => 'Alright now!'"
puts '----------'
y = 9
x = 10
if (x + 1) <= (y)
  puts "Alright."
elsif (x + 1) >= (y)
  puts "Alright now!"
elsif (y + 1) == x
  puts "ALRIGHT NOW!"
else
  puts "Alrighty!"
end

puts
puts '---------------------------------------------------------------------'
puts

puts "5. When you run the following code..."
def equal_to_four(x)
  if x == 4
    puts "yup"
  else
    puts "nope"
  end
end

equal_to_four(5)
puts "You get the following error message.."
puts "exercise.rb:8: syntax error, unexpected end-of-input, expecting keyword_end"
puts "Why do you get this error and how can you fix it?"
puts 
puts "Answer: `end` keyword denoting end of if block (based on indentation 
        of the single occurence of `end` already w/in the code)
      - place an indented `end` just below line - `puts 'nope'`"

puts
puts '---------------------------------------------------------------------'
puts

puts "6. Write down whether the following expressions return true or false or 
   raise an error. Then, type the expressions into irb to see the
   results."

(32 * 4) >= "129" # ERROR => can't compare string and integer
847 == '847'      # => false
'847' < '846'     # => false
'847' > '846'     # => true
'847' > '8478'    # => false
'847' < '8478'    # => true
