# scrivere la soluzione qui...
.globl is_suffix
is_suffix:
    pushl %esi
    pushl %ebx
    pushl %edi

    movl 16(%esp),%eax   #s1  puntatori
    movl 20(%esp),%edi   #s2

    movl %eax, %esi  #s1_aux puntatori
    movl %edi, %ebx  #s2_aux 
L1: 
    movb (%esi), %dl  #*s1_auxx
    testb %dl , %dl 
    je L2
    addl $1,%esi
    jmp L1
L2:
    movb (%ebx), %dh  #*s2_aux
    testb %dh, %dh
    je L3
    addl $1,%ebx
    jmp L2
L3:
    cmpl %esi, %eax
    je R 

    cmpl %ebx, %edi
    je R 

    #decremento INDIRIZZO di s1_aux 
    #leggo il valore e lo comparo con s2_aux

    decl %esi
    decl %ebx
    movb (%esi), %cl   #*--s1_aux
    cmpb (%ebx),%cl
    jne R 
    jmp L3
R: 
    cmpl %esi,%eax
    jne F 

    cmpb (%ebx),%cl
    jne F 
    movl $1,%eax
    jmp R_FIN
F: 
    xorl %eax,%eax
R_FIN:
    popl %edi
    popl %ebx
    popl %esi
    ret 

#   &&
# 0   0   0 
# 0   1   0
# 1   0   0
# 1   1   1
