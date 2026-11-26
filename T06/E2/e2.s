# Inserisci la soluzione qui...
.globl list_equal
list_equal:
	pushl 	%ebx
	movl 	8(%esp), %ebx
	movl 	12(%esp), %ecx
L:
	testl 	%ebx, %ebx
	je	P
	testl 	%ecx, %ecx
	je 	P
	movw 	(%ebx), %dx
	cmpw	%dx, (%ecx)
	jne 	T
	movl 	4(%ebx), %ebx
	movl 	4(%ecx), %ecx
	jmp 	L
T:
	xorl 	%eax, %eax
	jmp 	R
P:
	testl 	%ebx, %ebx
	sete 	%al
	testl 	%ecx, %ecx
	sete	%ah
	andb 	%ah, %al
	movsbl 	%al, %eax
R:
	popl 	%ebx
	ret
