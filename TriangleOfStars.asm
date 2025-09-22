.data 
    prompt:.asciz "Enter the height: "
    star:.asciz "*"
    newline:.asciz "\n"
.text 
.globl _start
_start:
      la a0,prompt
      li a7,4
      ecall 
      li a7,5
      ecall
      
      outer_loop:
      beq a0,zero,exit
      mv a0,t0
      
      innerLoop:
      beq t0,zero, endInnerLoop
      la a0, star
      li a0,4
      ecall
      li a7,5
      ecall  
      
      addi t0,t0,-1
      j innerLoop
      endInnerLoop:
      la a0,newline
      li a0,4
      ecall 
      li a7,5
      ecall 
      addi a1,a1,-1  
exit:
    li a7,10
    ecall 
