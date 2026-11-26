# scrivere la soluzione qui..
.globl counteq
counteq:
    push %edi
    push %esi
    movl 12(%esp),%ecx  # v1
    movl 16(%esp),%edx  # v2
    movl 20(%esp),%edi  # n
    xorl %eax,%eax      # cnt 
    decl %edi           #scorro array da n-1 fino a 0 compreso
L:
    testl %edi,%edi
    jl R 
    movw (%ecx,%edi,2), %si
    cmpw %si, (%edx,%edi,2)
    jne NE
    incl %eax 
NE:
    decl %edi
    jmp L
R:
    pop %esi
    pop %edi
    ret

