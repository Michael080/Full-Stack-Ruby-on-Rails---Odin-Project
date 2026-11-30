# puts, print, p, compared

# you should already mostly know the differences between puts & print
#
# p - should be used for debugging as it presents a more "raw" version
# of objects:
message_w_newline = "Hola.\n"

puts message_w_newline # doesn't show as string w/ "" or \n => Hola.n

p message_w_newline # => "Hola.\n"

# lets say an array is misbehaving, p will help spot a nil value
jank_arr = [1, 2, nil]

# puts would only print a blank line when reaching the nil value
# - p ONLY returns `nil` if it is passed a `nil`
  # - puts returns nil on ANYTHING passed to it
p jank_arr # => [1, 2, nil]


# pretty printing - produces "prettier" formatting on large hashes etc,.
pp jank_arr # for syntax, the output will be same as p above w/ this example
