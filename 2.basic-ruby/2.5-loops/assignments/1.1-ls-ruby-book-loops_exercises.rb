puts
puts "------------------------------------------------------------------"
puts

puts "Exercises"
puts
puts "1. What does the each method in the following program return after
   it is finished executing?"
puts

x = [1, 2, 3, 4, 5]
x.each do |a|
  a + 1
end

puts "answer: it returns the original array => [1, 2, 3, 4, 5]"


puts
puts "------------------------------------------------------------------"
puts

puts "2. Write a while loop that takes input from the user, performs an
    action, and only stops when the user types 'STOP'. Each loop can get
    info from the user."
puts


loop do
   puts "Would you like another?"
   answer = gets.chomp
   if answer == 'STOP'
      break
   end
end
