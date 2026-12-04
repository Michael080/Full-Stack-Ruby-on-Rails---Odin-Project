# Rewrite examples from [ruby-loops section](https://www.theodinproject.com/lessons/ruby-loops)
# using alternative methods while achieving same results

# ORIGINAL
i = 0
loop do
  puts "i is #{i}"
  i += 1
  break if i == 10
end

puts "i: #{i}"

# REWRITE via `for`
puts
puts "---"
puts

for i in 0..9       # <-- ORIGINAL only prints up to `9`
  puts "i is #{i}"
end


# ORIGINAL - commented for sanity
# while gets.chomp != "yes" do
  # puts "Are we there yet?"
# end

# REWRITE via `until`
puts
puts "---"
puts

# commented out for sanity - but this solution is nicer than original
# puts "Are we there yet?" until gets.chomp == "y" 

# OR via `loop`
loop do
  puts "Are we there yet?"
  answer = gets.chomp
  if answer == 'y'
    break
  end
end
# NOTE: this solution is better than the others from a UX perspective
# as the message "Are we there yet?" is printed to console before the
# first run which requires user input
puts
puts "---"
puts


# ORIGINAL
5.times do
  puts "Hello, world!"
end

# OR - single line
5.times { |i| puts 'hello?' } # least keystrokes

# REWRITE via `for`
for i in 0..4 do
  puts "hola world"
end


# REWRITE via `each`
(0..4).each { puts 'hola amiga' }
