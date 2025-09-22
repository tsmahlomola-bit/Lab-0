.data 
   prompt:.asciz "Enter number between 0-6 to correctly convert: "
   msg1:.asciz "MANTAHA"
   msg2:.asciz "LABOBELI"
   msg3:.asciz "LABORARO"
   msg4:.asciz "LABONE"
   msg5:.asciz "LABOHLANO"
   msg6:.asciz "MOQEBELO"
   msg7:.asciz "SONTAHA"
   msgDefault:.asciz "Invalid choice...!"
   
.text 
.globl _start
_start:
      #print prompt message
      la a0,prompt
      li a7,4
      ecall 
      li a0,1
      #read integer from the keyboard
      li a7,5
      ecall
      mv t0, a0
      
      #switch cases
      
      beq t0, t1 , case1
      li t1, 1
      
      beq t0,t1,case2
      li t1, 2
      
      beq t0,t1,case3
      li t1,3
      
      beq t0,t1,case4
      li t1, 4
      
      beq t0 ,t1 , case5
      li t1, 5
      
      beq t0,t1,case6
      li t1, 6
      
      beq t0,t1,case7
      li t1,7
      j default
      
      case1:
      la a0,msg1
      li a7,4
      ecall 
      j end_program
      
      case2:
      la a0,msg2
      li a7,4
      ecall
      j end_program
      
      case3:
      la a0,msg3
      li a7,4
      ecall
      j end_program
      case4:
      la a0,msg4
      li a7,4
      ecall 
      j end_program
      
      case5:
      la a0,msg5
      li a7,4
      ecall
      j end_program
      
      case6:
      la a0,msg6
      li a7,4
      ecall
      j end_program
      
      case7:
      la a0,msg7
      li a7,4
      ecall 
      j end_program
      
      default:
      la a0,msgDefault
      li a7,4
      ecall 
      
end_program:      
               li a7,10
               ecall 
