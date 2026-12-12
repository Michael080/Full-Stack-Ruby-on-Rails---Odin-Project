# Method Arguments & How To Use Them Correctly

# standard args. (aka required args.)
def write(file, data, mode)
end

# if 3 args aren't passed an error will be thrown
write('cat.txt', 'cats are coo', 'w')


# optional arguments via default values
# NOTE: arguments are order dependent for methods defined in this way 
def write_options(file, data, mode = 'w')
end

# now if only two args. passed third will default to 'w'
write_options('cat.txt', 'cats are coo')


# keyword arguments
# to define parameters that do not enforce ordered args.
def write_options_keywords(file:, data:, mode: 'w')
end

# the syntax for calling the method is also different
write_options_keywords(data: 123, file: 'test.txt')


# variable args. - make number of args. unlimited
#   - args. passed as array
def print_all(*args)
  puts args
end

print_all(1, 2, 3, 4, 5, 6, 7)

# variable args. can combine with other types
def print_all_chapters(title, *chapters)
end


# NOTE: The different types of args. follow order precedence rules:
#       required  ->  optional  ->  variable  ->  keyword


# method w/ ALL possible arg. types:
def testing(a, b = 1, *c, d: 1, **x)
  p a,b,c,d,x
end
# `**x` - is the same as variable arguments, but for keyword arguments.
# It will be a hash instead of an array
