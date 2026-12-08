# #clear - removes all elems
arr = [1, 2, 3]

arr.clear # => []


# #insert - inserts given objects before element @ offset index
arr = [1, 2, 3]

# insert chars before `3`
arr.insert(2, 'a', 'b') # => [1, 2, 'a', 'b', 3]


# #sample - returns random elements from `self`, as selected by the
# object given by the keyword argument `random`.
a = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] 
a.sample # => 4
a.sample # => 8

# for more than one value:
a.sample(4) # => [5, 9, 4, 0, 3]

# #shuffle - returns new array containing all elements from `self` in
# a random order, as selected by the object given by the keyword
# argument `random`:
a = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
a.shuffle # => [4, 2, 7, 0, 8, 5, 6, 3, 1, 9]
# mutate caller w/ !bang
a.shuffle!
