# loops.rb
#
# loop - It’s an infinite loop that will keep going unless you specifically
# request for it to stop, using the break command. Most commonly, break is
# used with a condition

i = 0

loop do
  i += 1
  break if i == 10
end

# while - similar to `loop` but condition declared up front
while i < 10 do
  i += 1
end

# you can use while loops to repeatedly ask a question of the user until they
# give the desired response:

# while gets.chomp != "y" do
  # puts "Are we there yet?"
# end


# until - while loop continues for as long as the condition is true, whereas
# an until loop continues for as long as the condition is false

# NOTE: use case - when writing a while and your conditional includes `!` logical 
# not, use an `until` instead
# using this principle to refactor the above, (commented), block:

# until gets.chomp == "y" do
  # puts 'are we there yet?'
# end

i = 0 

until i >= 10 do
  puts "i: #{i}"
  i += 1
end


# range - defines an interval
(1..5)  # inclusive range: 1, 2, 3, 4, 5
(1...5) # exclusive range: 1, 2, 3, 4

# OR
# inclusive similar to: 
i <= 5 
# exclusive similar to:
i < 5

# range of letters:
('a'..'d') # a, b, c, d

for i in 0..5
  puts "#{i} zombies incoming!"
end


# times loop
5.times do
  puts 'hola'
end

# if accessing the iterator is needed:
5.times do |number|
  puts number       # => 0, 1, 2, 3, 4
end


# upto/downto - methods to iterate from a starting number either up to
# or down to another number
5.upto(8) { |num| print num }    # => 5678
puts
8.downto(5) { |num| print num }  # => 8765
