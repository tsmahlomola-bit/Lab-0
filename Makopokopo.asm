.data 
   
   prompt:.asciz "Enter Makopokopo in litres: "
   firstR:.asciz "Makokopo[20litres]: "
   remainderR:.asciz "\nRemaining makopokopo in litres: "
   
.text 
.globl _start
_start:
   li a7,4
   la a0,prompt
   ecall 
   
   li a7,5
   ecall 
   mv t0,a0
   
   li t1,20
   div t2,t0,t1
   rem t3,t0,t1
   
   li a7,4
   la a0,firstR
   ecall 
   
   
   li a7,1
   mv a0,t2
   ecall 
   
   li a7,4
   la a0,remainderR
   ecall 
   
   li a7,1
   mv a0,t3
   ecall 
exit:
   li a7,10
   ecall 
