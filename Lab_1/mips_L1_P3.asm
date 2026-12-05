.text
main:

la $a0, str1
li $v0, 4
syscall

la $a0, str2
li $v0, 4
syscall

la $a0, 20
li $v0, 1
syscall

la $a0, str3
li $v0, 4
syscall

li $v0, 10
syscall

.data
str1: .asciiz "Hello my name is Harrison Tinley \n"
str2: .asciiz "I am "
str3: .asciiz " years old.\n"