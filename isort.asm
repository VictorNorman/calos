# Insertion sort: sort a list of numbers into increasing order, in place.
#
# Inputs:  logical location 35 holds how many numbers there are (at most
#          20); the numbers start at logical location 36.
# Output:  the same locations, sorted.
# Code can be loaded anywhere.  All addresses are logical.
#
# Temporary storage:
#   32: address of the next number to insert
#   33: address just past the end of the list
#   34: the number being inserted (the "key")

__main: 0
# location 0: start with the second number
mov 37 32
mov *35 reg0
add 36 reg0
mov reg0 33

# OUTER LOOP: location 4
# stop when every number has been inserted
mov *32 reg0
mov *33 reg1
sub reg0 reg1
jez reg1 31
jlz reg1 31
# save the key, then point reg0 at the number before it
mov *reg0 reg1
mov reg1 34
sub 1 reg0

# INNER LOOP: location 12
# stop if we have moved past the start of the list
mov reg0 reg2
sub 36 reg2
jlz reg2 24
# stop if this number is not bigger than the key
mov *reg0 reg1
mov *34 reg2
sub reg1 reg2
jez reg2 24
jgz reg2 24
# otherwise move it up one place and look further left
add 1 reg0
mov reg1 *reg0
sub 2 reg0
jmp 12

# INSERT: location 24
# put the key just after where we stopped
add 1 reg0
mov *34 reg1
mov reg1 *reg0
# go on to the next number
mov *32 reg0
add 1 reg0
mov reg0 32
jmp 4

# DONE: location 31
end
# 3 temporary values, the count, and up to 20 numbers.
__data: 24
