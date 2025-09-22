.data 
   prompt1:.asciz "Enter the total number of cattle required: "
   prompt2:.asciz "Enter number of cattle the family brought: " 
   prompt3:.asciz "Enter the minimum number of mahali to pay: "
   response1:.asciz "Not enough for mahali"
   response2:.asciz "Small herd"
   response3:.asciz "Wealthy cattle owner"
.text 
.globl _start
_start:
    la a0,prompt1
    li a7,4
    ecall 
    li a7,5
    ecall
    
    mv a0,t0
    
    la a0,prompt2
    li a7,4
    ecall  
    li a7,5
    ecall 
    mv a1,t1
    
    la a0,prompt3
    li a7,4
    ecall 
    li a7,5
    ecall 
    
    mv a0,t3
    
    blt t0,t1, is_less_than
    la a0,response3
    li a7,4
    ecall 
    j end_program

    is_less_than:
    la a0,response2
    li a7,4
    ecall 
    blt t1,t3, not_enough
    la a0,response1
    li a7,4
    ecall 
    j not_enough
    not_enough:
    li a7,5
    ecall 
    
    end_program:
    li a7,10
    ecall 
    
