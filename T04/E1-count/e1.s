.globl count

count:                                  
    movl 4(%esp),%ecx
    xorl %eax, %eax
L:  
    movb (%ecx), %dl 
    testb %dl, %dl   
    je R 
    incl %eax
    addl $1, %ecx
    jmp L
R: 
   ret
