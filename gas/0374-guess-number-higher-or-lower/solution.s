	.text
	.globl	guessNumber
	.type	guessNumber, @function
guessNumber:
	movl	$1, %ecx
	movl	%edi, %edx
.L374loop:
	cmpl	%edx, %ecx
	jg	.L374none
	movl	%edx, %r8d
	subl	%ecx, %r8d
	shrl	$1, %r8d
	addl	%ecx, %r8d
	pushq	%r8
	movl	%r8d, %edi
	call	guess@PLT
	popq	%r8
	testl	%eax, %eax
	je	.L374found
	js	.L374lower
	leal	1(%r8), %ecx
	jmp	.L374loop
.L374lower:
	leal	-1(%r8), %edx
	jmp	.L374loop
.L374found:
	movl	%r8d, %eax
	ret
.L374none:
	xorl	%eax, %eax
	ret
	.size	guessNumber, .-guessNumber
	.section	.note.GNU-stack,"",@progbits