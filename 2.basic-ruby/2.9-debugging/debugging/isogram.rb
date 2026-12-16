require 'pry-byebug'

# Debugging with Pry-byebug
# Pry is a Ruby gem that provides you with an interactive REPL while your
# program is running. The REPL provided by Pry is very similar to IRB but
# has added functionality. The recommended Ruby gem for debugging is
# Pry-byebug and it includes Pry as a dependency. Pry-byebug adds
# step-by-step debugging and stack navigation.

# require 'pry-byebug' <-- add to debug

def isogram? string
  original_length = string.length
  string_array = string.downcase.split

  # code evaluated after `binding` will not be w/in the scope of
  # the Pry session
  # NOTE: to evaluate next line of code to bring it "in session"
  # enter `next` w/in the pry session
  binding.pry

  unique_length = string_array.uniq.length
  original_length == unique_length
end

isogram?('Odin')

