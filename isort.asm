# Insertion sort: sort a list of numbers into increasing order, in place.
#
# Inputs:  location 700 holds how many numbers there are;
#          the numbers start at location 701.
# Output:  the same locations, sorted.
# Assumes this code is loaded at location 600.
#
# Temporary storage:
#   690: address of the next number to insert
#   691: address just past the end of the list
#   692: the number being inserted (the "key")

__main:
# location 600: start with the second number
mov 702 690
mov *700 reg0
add 701 reg0
mov reg0 691

# OUTER LOOP: location 604
# stop when every number has been inserted
mov *690 reg0
mov *691 reg1
sub reg0 reg1
jez reg1 631
jlz reg1 631
# save the key, then point reg0 at the number before it
mov *reg0 reg1
mov reg1 692
sub 1 reg0

# INNER LOOP: location 612
# stop if we have moved past the start of the list
mov reg0 reg2
sub 701 reg2
jlz reg2 624
# stop if this number is not bigger than the key
mov *reg0 reg1
mov *692 reg2
sub reg1 reg2
jez reg2 624
jgz reg2 624
# otherwise move it up one place and look further left
add 1 reg0
mov reg1 *reg0
sub 2 reg0
jmp 612

# INSERT: location 624
# put the key just after where we stopped
add 1 reg0
mov *692 reg1
mov reg1 *reg0
# go on to the next number
mov *690 reg0
add 1 reg0
mov reg0 690
jmp 604

# DONE: location 631
end
