# hashes.rb

# create
my_hash = {
  "a random word" => "ahoy",
  "Dorothy's math test score" => 94,
  "an array" => [1, 2, 3],
  "an empty hash within a hash" => {}
}

# create empty hash
my_hash = Hash.new

# or
hash = { 9 => 'nine', :six => 6, 'sox' => 'socks'}


# accessing values
shoes = {
  "summer" => "sandals",
  "winter" => "boots"
}

shoes["summer"] # => sandals

# if attempting to access a key which doesn't exist `nil` is returned
shoes["this_key_dont_exist_foo"] # => nil

# to prevent mistakenly using non-existent keys use `fetch`
shoes.fetch("this_key_dont_exist_foo") # ERROR! => 

# OR - set default value on ERROR
shoes.fetch("this_key_dont_exist_foo", "oops") # => "oops" 


# add / change data
# add
shoes["fall"] = "sneakers"

shoes     #=> {"summer"=>"sandals", "winter"=>"boots", "fall"=>"sneakers"}

# change 
shoes["summer"] = "crocs"

# remove
shoes.delete("summer") # => "crocs"


# methods
books = {
  "Infinite Jest" => "David Foster Wallace",
  "Into the Wild" => "Jon Krakauer"
}

books.keys      #=> ["Infinite Jest", "Into the Wild"]
books.values    #=> ["David Foster Wallace", "Jon Krakauer"]

# merge two hashes
hash1 = { "uno" => 1, "dos" => 2 }
hash2 = { "dos" => 3, "four" => 4 }

# NOTE: the value for the duplicate key "dos" is overwritten by the value
# for that key stored in `hash2`
hash1.merge(hash2) # => {"uno" => 1, "dos" => 3, "three" => 3, "four" => 4}


# symbols as hash  keys 
# in the real world, you’ll almost always see symbols (like :this_guy) used
# as keys. This is predominantly because symbols are far more performant
# than strings in Ruby, but they also allow for a much cleaner syntax when
# defining hashes

# 'rocket' syntax
american_cars = {
  :chevrolet => "Corvette",
  :ford => "Mustang"
}

# symbols
japanese_cars = {
  honda: "Accord",
  toyota: "Corolla"
}
# NOTE: both (above) examples are valid symbols as keys, `honda: "Accord"` -
# syntax ONLY WORKS W/ SYMBOLS! `9: "Accord"` would be invalid

# accessing values w/ symbols
american_cars[:ford] # => Mustang
