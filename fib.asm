# Generate the Fibonacci sequence: 1, 1, 2, 3, 5, 8, ...
#
# Inputs:  logical location 25 holds how many numbers to generate
#          (at least 2, at most 20).
# Output:  the numbers, starting at logical location 30.
# Code can be loaded anywhere.  All addresses are logical.
#
# Temporary storage:
#   26, 27: the two most recent numbers
#   28: location where the next number goes
#   29: how many numbers are left to generate

__main: 0
# fib1 and fib2 both start at 1.
mov 1 26
mov 1 27

# Output the first two numbers.
mov 1 30
mov 1 31
# The next number goes in location 32.
mov 32 28
# Numbers left = the input minus the 2 we just wrote.
mov *25 reg0
sub 2 reg0
mov reg0 29

# LOOP: location 8
mov *29 reg0
# jump to the end if none are left
jez reg0 24

mov *26 reg0
mov *27 reg1
# copy 2nd number to reg2
mov reg1 reg2
# add first number
add reg0 reg2
# the 2nd number becomes the 1st
mov reg1 26
# the new number becomes the 2nd
mov reg2 27
# load output location into reg0
mov *28 reg0
# write the new number to the output
mov reg2 *reg0
# increment the output location
add 1 reg0
mov reg0 28

# decrement the numbers left
mov *29 reg2
sub 1 reg2
mov reg2 29
jmp 8

# END: location 24
end
# 1 input, 4 temporary values, and up to 20 numbers of output.
__data: 25
