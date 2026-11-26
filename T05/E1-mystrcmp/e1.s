
.globl my_strcmp
my_strcmp:
    movl 4(%esp),%eax
    movl 8(%esp),%ecx
L:
    movb (%eax),%dl  #lo devo salvare in un altro registro altrimenti sto modificando il puntatore
    movb (%ecx),%dh  #sto modificando ecx

    testb %dl,%dl
    je F 

    cmpb %dh,%dl 
    jne F 

    addl $1,%eax
    addl $1,%ecx
    jmp L 

F:
    subb %dh,%dl
    movb %dl,%al
    ret  # sto chiamando la ret ma il valore di ritorno è in eax?



   #(s1!=0 && s1-s2==0)
   # if  s1==0  ->tutto falso
   # if  S1!=0  -> verifico la 2

