# comparisons.rb
# notes already exist on comparisons elsewhere but there are some interesting
# things the ls book demonstrates that odin hasn't yet:

# </> on strings - less-than / greater-than comparisons are a bit tricky
# as ruby compares the strings character by character which results in
# some evaluations behaving seemingly expected but others not so much
"7" > "4" # => true
"70" > "8" # returns false upon comparison of 7 & 8 => false
# similarly:
"7" > "40" # => true


# NOTE: ternary operator - Ternary expressions should usually be used to select
# between 2 values, not to choose between two actions.


# case statements - see `..2.basic-ruby/2.4-conditional-logic/conditional-logic.rb`
# for most notes on case statements
#
# case w/ no argument/s
a = 5

case
when a == 5
  puts "a is 5"
when a == 6
  puts "a is 6"
else
  puts "a is neither 5, nor 6"
end

# as opposed to 
case a
when 5
  puts "a is 5"
when 6
  puts "a is 6"
else
  puts "a is neither 5, nor 6"
end


# assigning values using logical operators
foo = nil
bar = 'qux'
is_ok = foo || bar
puts "is_ok: #{is_ok}" # => qux
# 'qux' in many instances can be used as if it were the actual boolean `true`
# but this is not best practice
#
# an alternative solution using ternary operator, now is_ok will always be
# a boolean value
is_ok = (foo || bar) ? true : false # => true

# consice coercion via !!
!'qux' # returns opposite truthy-value => false
!!'qux' # returns opposite of opposite (aka ACTUAL truthiness) => true
# SO:
foo = nil
bar = 'qux'
is_ok = !!(foo || bar)
puts "is_ok: #{is_ok}" # => true
