# ruby-input-and-output.rb

# gets - once user enters input returns the provided input
puts "user please input your user input:"
user_input = gets
'wang' # <-- user input
# => "'wang'\n" : returns the input text + \n (newline)

# to trim the newline creator gets appended 
puts "user please input your user input:"
user_input = gets.chomp
# => "'wang'" : returns the input text w/out newline
