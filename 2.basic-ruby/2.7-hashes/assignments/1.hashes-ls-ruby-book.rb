# merge - mutating the caller via !bang
yum = { drink: 'tea', eat: 'marshmallows' }
yummmers = { dessert: 'icecream' }

yum.merge!(yummmers)


# iterating over hashes
yum.each do |key, value|
  puts "My #{key} is #{value}"
end


# hashes as optional parameters
def greet(name, options = {})
  if options.empty?
    puts "Hi, my name is #{name}"
  else
    puts "Hi, my name is #{name} and I'm #{options[:age]}" +
      " years old and I live in #{options[:city]}."
  end
end

greet('Bob') # => Hi my name is bob
# w/ options
greet("Bob", {age: 62, city: "New York City"}) # =>
# Hi, my name is Bob and I'm 62 years old and I live in New York City.

# OR - via alternative (simpler) syntax
greet("Bob", age: 62, city: "New York City")
# NOTE: if the hash were the first argument the brackets would be required


# a note on hash keys - it is possible to use a different data type for a key.
# string
{'height' => '6 ft'}
# array
{['height'] => '6 ft'}
# int - floats work as well
{6 => '6 ft'}
# hash
{{key: 'key'} => 'hash as key'}


# common hash methods
#
# key? - allows you to check if a hash contains a specific key. It returns
# a boolean value.
people = { bob: 42, sally: 40 }
people.key?(:bob) # => true

# OR
people = { 'bob' => 42, 'sally' => 40 }
people.key?('bob') # => true

# select - allows you to pass a block and will return any key-value pairs
# that evaluate to true when passed to the block
people.select { |key,value| puts key == 'bob' }

# fetch - allows you to pass a given key and it will return the value for
# that key if it exists
people.fetch('bob') # => 42

# fetch w/ default return value (for error handling)
people.fetch('jeff', 'no jeff here try again...') # => no jeff here try again...

# to_a - returns an array version of your hash
people.to_a # => [["bob", 42], ["sally", 40]]

# keys / values - retrieve ALL keys or values from hash
people.keys   # => ["bob", "sally"]
people.values # => [42, 40]
# NOTE: return value in array format (apparently for the purpose of printing
# to console)

puts

# use keys/values to loop over hash
people.keys.each { |key| puts key }


# NOTE: A Note on Hash Order:
# In the oldest versions of Ruby, you could not rely on hashes maintaining
# order; that is, the order in which keys/value pairs are stored was not
# well-defined. In all modern Ruby versions (1.9 and higher), hashes maintain
# the order in which they're stored. 


puts
puts "----------------------------------------------------------------------"
puts

puts "Exercises"
puts
puts "1. Given a hash of family members, with keys as the title and an array
   of names as the values, use Ruby's built-in select method to gather only
   siblings' names into a new array."

family = {  uncles: ["bob", "joe", "steve"],
            sisters: ["jane", "jill", "beth"],
            brothers: ["frank","rob","david"],
            aunts: ["mary","sally","susan"]
          }

siblings = family.select do |relation,name|
  relation == :sisters || relation == :brothers
end

values = siblings.values

p values


puts
puts "----------------------------------------------------------------------"
puts

puts "2. Look at Ruby's merge method. Notice that it has two versions. What
   is the difference between merge and merge!? Write a program that uses both
   and illustrate the differences."
puts

puts "Answer:"
puts "`merge` - returns new hash consisting of a merge of the calling hash and
   hash/es passed as arguments."
puts

puts "`merge!` - merges hashes in the same way as `merge` but instead of returning
   a new hash as a result, the calling hash is merged w/ hash/es passed as arguments
   and the calling hash is returned."

puts
puts "----------------------------------------------------------------------"
puts

puts"3. Using some of Ruby's built-in Hash methods, write a program that loops
   through a hash and prints all of the keys. Then write a program that does
   the same thing except printing the values. Finally, write a program that
   prints both."
puts

thangs = { jiggawatts: 3, thingamabobs: 2.0, thangalang: 'schwangalang' }

puts "keys: #{thangs.keys}"
puts
puts "values: #{thangs.values}"
puts

puts "keys via loop:"
thangs.select do |key,val|
  puts key
end

puts
puts "values via loop:"
thangs.select do |key,val|
  puts val
end

puts
puts "----------------------------------------------------------------------"
puts

puts "5. Given the following expression, how would you access the name of the person?"
puts

person = {name: 'Bob', occupation: 'web developer', hobbies: 'painting'}

person[:name]

puts
puts "----------------------------------------------------------------------"
puts

puts "6. What's the difference between the two hashes that were created?"

x = "hi there"
my_hash = {x: "some value"}
my_hash2 = {x => "some value"}

puts
puts "Answer:"
puts "`my_hash` - uses a symbol for the key in its definition."
puts
puts "`my_hash2` - due to the usage of the 'hash rocket' and how ruby interprets 
   them, uses the string value for `x`, ('hi there'), for the key in its definition."

puts 
puts "----------------------------------------------------------------------"
puts

puts "7. If you see this error, what do you suspect is the most likely problem?"

puts "`NoMethodError: undefined method `keys' for Array`"
puts
puts "Answer:"
puts "B. There is no method called keys for Array objects."
