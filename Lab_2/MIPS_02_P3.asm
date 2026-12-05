# Author: Harrison Tinley
.text
main:
    #give prompts and get 2 strings
    la $a0, numPrompt
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t0, $v0 # moves the number to t0 for later
    
    la $a0, numPrompt
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t1, $v0 # moves the number to t1 for later

    # get the quotient and remainder
    div $t2, $t0, $t1
    rem $t3, $t0, $t1
    
    # print a string
    la $a0, message_1
    li $v0, 4
    syscall
    
    # print the sum of $t0 and $t1
    move $a0, $t2 # moves the number from t0 to a0
    li $v0, 1
    syscall
    
    # print a string
    la $a0, message_2
    li $v0, 4
    syscall
    
    # print the difference of $t0 and $t1
    move $a0, $t3 # moves the number from t0 to a0
    li $v0, 1
    syscall
    
    # end the program
    li $v0, 10
    syscall
.data
    numPrompt: .asciiz "Enter a number: "
    message_1: .asciiz "The quotient is "
    message_2: .asciiz "\nThe remainder is "