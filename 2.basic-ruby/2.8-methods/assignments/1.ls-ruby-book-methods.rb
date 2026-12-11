def say(words)
  puts words + '.'
end

say('thang')


puts
puts "-----------------------------------------------------------------------"
puts

puts "1. Write a program that prints a greeting message. This program should
   contain a method called greeting that takes a name as its parameter and returns a string."
puts

def greeting(name='Anon')
  puts "Hello, #{name}."
end

greeting
greeting 'Bob'


puts
puts "-----------------------------------------------------------------------"
puts

puts "2. What do the following expressions evaluate to? That is, what value
   does each expression return?"

x = 2                       # => 2

puts x = 2                  # => nil

# NOTE: `p`: unlike `puts`/`print` returns the value passed to it
p name = "Joe"              # => 'Joe'

four = "four"               # => 'four'

print something = "nothing" # => nil


puts
puts "-----------------------------------------------------------------------"
puts

puts "3. Write a program that includes a method called multiply that takes
   two arguments and returns the product of the two numbers."

def multiply(num1, num2)
  num1 * num2
end

multiply 5,2


puts
puts "-----------------------------------------------------------------------"
puts

puts "4. What will the following code print to the screen?"

def scream(words)
  words = words + "!!!!"
  return
  puts words
end

scream("Yippeee")

puts
puts "Answer: It will not put anything to screen because the `puts` line will
   never be executed."


puts
puts "-----------------------------------------------------------------------"
puts

puts "5. 1) Edit the method definition in exercise #4 so that it does print
   words on the screen. 2) What does it return now?"
  
def scream(words)
  words = words + "!!!!"
  puts words
end

scream("Yippeee")

puts "Answer: It returns `nil`."


puts
puts "-----------------------------------------------------------------------"
puts

puts "6. What does the following error message tell you?"
puts
puts "ArgumentError: wrong number of arguments (1 for 2)
  from (irb):1:in `calculate_product'
  from (irb):4
  from /Users/username/.rvm/rubies/ruby-2.5.3/bin/irb:12:in `<main>'"
puts

puts "Answer: It's saying that only one argument was given when two are required."
