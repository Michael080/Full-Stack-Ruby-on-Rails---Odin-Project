# avoid typing quotes for every string by:
array = %w(no need for quotes!)


# convert array to string
string = array.join(" ") # => "no need for quotes!"

# convert string back to array
arrayified_string = string.split # => ["no", "need", "for", "quotes!"]

