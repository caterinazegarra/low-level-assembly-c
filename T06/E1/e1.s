# Inserisci qui la soluzione...
.globl list_add_first
list_add_first:
	subl 	$4, %esp
	movl 	$8, (%esp)
	call 	malloc
	testl 	%eax, %eax
	je 	F
	movw 	12(%esp), %cx
	movw 	%cx, (%eax)	
	movl	8(%esp), %ecx
	movl 	%ecx, %edx
	movl	(%ecx), %ecx
	movl 	%ecx, 4(%eax)
	movl 	%eax, (%edx)
	xorl 	%eax, %eax
	jmp 	R
F:
	movl 	$-1, %eax
R:
	addl 	$4, %esp
	ret