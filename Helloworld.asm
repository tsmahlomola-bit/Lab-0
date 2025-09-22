.data 
   msg:.asciz "Hello world!\n"
.text 
.globl _start
_start:
   li a7,4
   la a0, msg
   ecall 
   
   li a7,10
   ecall  
