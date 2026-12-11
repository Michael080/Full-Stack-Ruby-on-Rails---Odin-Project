# methods.rb
# 
# "Many languages distinguish between functions, which have no associated object,
# and methods, which are invoked on a receiver object. Because Ruby is a purely
# object-oriented language, all methods are true methods and are associated with
# at least one object."

# creation
def name
  'Lob Schmomson'
end
# def (for "define" methinks...) - built-in keyword initiating method definition

name # => 'Lob Schmomson'


# default params.
def greet(name = 'wutchamacallem')
  'hola, ' + name + '!'
end

puts greet # => 'hola, wutchamacallem!'


# implicit return - methods implicitly return the last line executed w/in the
# method 
#
# *the last line executed isn't necessarily the last line in the method block*:
def even_odd(number)
  if number.even?
    'even number'
  else
    'odd number'
  end
end


# explicit return
def my_name
    return 'joe smith'
    'jane doe' # <-- line will NEVER run
end

# an explicit return can be useful when you want to write a method that checks
# for input errors before continuing
def even_odder(number)
  unless number.is_a? Numeric
    # NOTE: "forces" return to exit method execution
    return 'a number was not entered.'
  end
  
  if number.even?
    'even :)'
  else
    'odd :)'
  end
end

puts even_odder "20" # => even :)


# chaining methods
phrase = ["be", "to", "not", "or", "be", "to"]

puts phrase.reverse.join(" ").capitalize


# predicate methods - methods that return a boolean and end w/ `?`
5.even?
7.odd?

12.between?(10, 15) # => true
# NOTE: you may want to reserve the usage of ? @ the end of a method 
# name for those that return booleans
