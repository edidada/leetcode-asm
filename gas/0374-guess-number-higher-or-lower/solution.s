	.text
	.globl	guessNumber
	.type	guessNumber, @function
guessNumber:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$8, %rsp
	movl	$1, %r12d
	movl	%edi, %r13d
.L374loop:
	cmpl	%r13d, %r12d
	jg	.L374none
	movl	%r13d, %r14d
	subl	%r12d, %r14d
	shrl	$1, %r14d
	addl	%r12d, %r14d
	movl	%r14d, %edi
	call	guess@PLT
	testl	%eax, %eax
	je	.L374found
	js	.L374lower
	leal	1(%r14), %r12d
	jmp	.L374loop
.L374lower:
	leal	-1(%r14), %r13d
	jmp	.L374loop
.L374found:
	movl	%r14d, %eax
	jmp	.L374ret
.L374none:
	xorl	%eax, %eax
.L374ret:
	addq	$8, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	ret
	.size	guessNumber, .-guessNumber
	.section	.note.GNU-stack,"",@progbits