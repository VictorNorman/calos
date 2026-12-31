# Find the greatest common divisor (GCD) of two positive numbers.
#
# Inputs:  logical locations 12 and 13
# Output:  logical location 14
# Code can be loaded anywhere.  All addresses are logical.
# Both inputs must be greater than 0, or the program loops forever.
#
# Method (Euclid's algorithm, by subtraction): subtract the smaller
# number from the larger one, over and over, until the two are equal.
# That value is the GCD.  Example: (48, 18) -> (30, 18) -> (12, 18)
# -> (12, 6) -> (6, 6), so the GCD is 6.
#
# Registers:
#   reg0: first number
#   reg1: second number
#   reg2: reg0 - reg1, used to compare the two

__main: 0
# location 0: load the two inputs
mov *12 reg0
mov *13 reg1

# LOOP: location 2
# Compare by computing reg0 - reg1 in reg2, which leaves
# reg0 and reg1 unchanged.
mov reg0 reg2
sub reg1 reg2
# difference is 0: the numbers are equal, so we are done
jez reg2 10
# difference is negative: reg1 is the bigger one
jlz reg2 8

# otherwise reg0 is bigger: location 6
# reg0 = reg0 - reg1
sub reg1 reg0
jmp 2

# reg1 is bigger: location 8
# reg1 = reg1 - reg0
sub reg0 reg1
jmp 2

# DONE: location 10
# reg0 and reg1 both hold the GCD; store it
mov reg0 14
end
# Need space for 3 values: 2 operands and the result.
__data: 3
