.globl f
f:      
    pushl %edi
    pushl %esi
    pushl %ebx
    subl $8,%esp

    movl 24(%esp),%ebx #b
    movl 28(%esp),%esi  #di

    movl %ebx,(%esp)
    movl %esi,4(%esp)
    call g 

    movl %eax,%edi

    movl %esi,(%esp)
    movl %ebx,4(%esp)
    call g      #dopo la prima call dovrei rileggere da memoria
                #preferisco salvare in registri calle saved

    addl %edi,%eax

    addl $8,%esp
    popl %ebx
    popl %esi
    popl %edi
    ret


  