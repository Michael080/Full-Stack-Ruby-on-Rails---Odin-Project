puts "1. Write a program called name.rb that asks the user to type in 
   their name and then prints out a greeting message with their name included."
puts

puts "enter first name please:"
first_name = gets.chomp
puts "enter last name please:"
last_name = gets.chomp
name = "#{first_name} #{last_name}"
puts "hello #{name}"

puts "------------------------------------------------------------------------"
puts

puts "2. Write a program called age.rb that asks a user how old they are and then
   tells them how old they will be in 10, 20, 30 and 40 years. Below is the output
   for someone 20 years old."
puts

puts "how old are you?"
age = gets.to_i
aged = 0

4.times do |n|
  age += 10  
  aged += 10  
  puts "You will be #{age} years old in #{aged} years."
end

puts "------------------------------------------------------------------------"
puts

puts "3. Add another section onto name.rb that prints the name of the user 10
   times. You must do this without explicitly writing the puts method 10 times
   in a row. Hint: you can use the times method to do something repeatedly."
puts

10.times do |n|
  puts name
end

puts "------------------------------------------------------------------------"
puts

puts "4. Modify name.rb again so that it first asks the user for their first
   name, saves it into a variable, and then does the same for the last name.
   Then outputs their full name all at once."

puts "------------------------------------------------------------------------"
puts

puts "5.1: 3"
puts "5.2: throws error because x is inaccessible to outer scope"
