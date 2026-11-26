# scrivere la soluzione qui...
.globl fib
fib:
    pushl %edi
    subl $4, %esp

    movl 12(%esp), %eax   # n
    cmpl $2, %eax
    jge F 
    jmp F1
F:  
    dec %eax
    movl %eax,(%esp)

    call fib
    movl %eax, %edi
    #il risultato ottenuto in eax lo metto in un calle saved 
    #perche devo fare un'ulteriore chiamata a funzione

    movl (%esp), %ecx
    decl %ecx
    movl %ecx,(%esp)
    call fib

    addl %edi, %eax
    jmp R
F1:
    movl $1, %eax
R: 
    addl $4, %esp
    popl %edi
    ret
