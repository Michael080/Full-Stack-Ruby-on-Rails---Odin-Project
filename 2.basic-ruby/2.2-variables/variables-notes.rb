# assignment "math" operator
age = 18
age += 1 # => 19

# mutation
location = "Barcelona"
myLocation = location.upcase

location # => Barcelona **unchanged as desired**
myLocation # => BARCELONA

myLocation = location.upcase! # changes original string!

location # => BARCELONA **OOPS!!!**
myLocation # => BARCELONA


