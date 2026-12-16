# debugging.rb

# Let’s say that for whatever reason, we need to write a method that takes
# a string and checks if the string is an isogram (a word that has no
# repeating letters) or not. Perhaps it’s a hostage situation that requires
# a pro debugger? 
def isogram?(string)
  original_length = string.length
  string_array = string.downcase.split('') # <-- split missing separator
  #string_array = string.downcase.split 
  unique_length = string_array.uniq.length
  original_length == unique_length
end

puts isogram?("Odin")


