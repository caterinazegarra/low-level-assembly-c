.globl binsearch
binsearch:
	pushl 	%ebx
	pushl 	%edi

	xorl 	%ebx, %ebx 
	movl 	16(%esp), %ecx 
	movl 	12(%esp), %edx 
L:
	cmpl 	%ecx, %ebx
	jge	T
	movl 	%ecx, %edi
	addl 	%ebx, %edi
	sarl 	$1, %edi
	movl 	(%edx, %edi, 4), %eax
	cmpl 	20(%esp), %eax
	je 	E
	cmovg	%edi, %ecx
	cmovl 	%edi, %ebx
	setl 	%al
	movsbl	%al, %eax
	addl 	%eax, %ebx
	jmp 	L

T:
	xorl 	%eax, %eax
	jmp 	R
E:
	movl 	$1, %eax
R:
	popl 	%edi
	popl 	%ebx
	ret
    