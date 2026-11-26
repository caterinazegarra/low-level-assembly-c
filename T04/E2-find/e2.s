# scrivere la soluzione qui...
.globl find
find:
    movl 4(%esp),%eax  #v
    movl 8(%esp),%ecx  #n
    movl 12(%esp),%edx #x
L:  
    testl %ecx,%ecx  #condizione su n
    jl F 
    cmpl (%eax,%ecx,4), %edx  #lo sto verificando al valore n
    jne T                   
    movl $1,%eax
    jmp R            
T: 
    decl %ecx        #decremento n fino ad arrivare a 0
    jmp L
F: 
    xorl %eax,%eax
R:
    ret 
