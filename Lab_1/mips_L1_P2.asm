#Loads the number '420' into the register a0. Note that you use la to load an address for a string, but for a number, you would need to use an li instruction.
#Loads the number '1' into register v0.
#Calls syscall.
#Loads the number '10' into register v0.
#Calls syscall.

.text

main:
li $a0, 420
li $v0, 1
syscall

li $v0, 10
syscall

.data
