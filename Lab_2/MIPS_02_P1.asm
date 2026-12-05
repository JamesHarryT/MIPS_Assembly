# Author: Harrison Tinley
.text
main:
    # print a string
    la $a0, numPrompt
    li $v0, 4
    syscall

    # read an integer
    li $v0, 5
    syscall
    move $t0, $v0 # moves the number to t0 for later
    
    # print a string
    la $a0, numPrompt
    li $v0, 4
    syscall

    # read a 2nd integer
    li $v0, 5
    syscall
    move $t1, $v0 # moves the number to t1 for later

    # print a string
    la $a0, message
    li $v0, 4
    syscall

    # multiply the numbers
    mul $t0, $t0, $t1
    
    # print the product of $t0 and $t1
    move $a0, $t0 # moves the number from t0 to a0
    li $v0, 1
    syscall
    # end the program
    li $v0, 10
    syscall
.data
    numPrompt: .asciiz "Enter a number: "
    message: .asciiz "The product is "