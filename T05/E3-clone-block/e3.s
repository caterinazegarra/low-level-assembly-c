# scrivere la soluzione qui...
.globl clone
clone:
    pushl %edi
    subl $12,%esp
    
    movl 24(%esp),%edx
    movl %edx,(%esp)
    call malloc 

    movl %eax,%edi
    testl %eax,%eax
    jne F 
    xorl %eax,%eax
    jmp R
F:
    movl 20(%esp), %ecx   #src
    movl 24(%esp), %edx   #n
    movl %eax,(%esp)
    movl %ecx,4(%esp)
    movl %edx,8(%esp)
    call memcpy
    movl %edi,%eax
R:
    addl $12,%esp
    popl %edi
    ret


