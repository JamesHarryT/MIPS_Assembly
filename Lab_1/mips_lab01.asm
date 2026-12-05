# Author: Harrison Tinley
.text
#program code goes here
main:
la $a0, myFavoriteMessage  # loads the string into register a0
li $v0, 4         # loads 4 into register v0
syscall           # does a syscall

li $v0, 10        # loads 10 into v0
syscall           # does a syscall

.data
#data like strings and vars go here
myFavoriteMessage: .asciiz "Hello World"











#performing system call, we put correct values in each register then do "syscall"

#li (load immediate) li $t0, 420 (loads 420 value into regester t0)
#la (load address) la $t0, some_string (loads value stored in "some_string" variable into register t0)
#syscall (system call) syscall executes call. Which service is called depends on value in register v0

#printing string in MIPS 1. put 4 in v0 (li $v0, 4) 2. put address of string into a0 (la $a0, string) 3. run service (syscall) 4. end/exit program putting 10 in v0 and running syscall (li $v0, 10) then (syscall)