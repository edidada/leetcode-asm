	.text
	.globl	firstBadVersion
	.type	firstBadVersion, @function
firstBadVersion:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movl	$1, %r12d
	movl	%edi, %r13d
.L278loop:
	cmpl	%r13d, %r12d
	jge	.L278done
	movl	%r13d, %r14d
	subl	%r12d, %r14d
	shrl	$1, %r14d
	addl	%r12d, %r14d
	movl	%r14d, %edi
	call	isBadVersion@PLT
	testl	%eax, %eax
	je	.L278good
	movl	%r14d, %r13d
	jmp	.L278loop
.L278good:
	leal	1(%r14), %r12d
	jmp	.L278loop
.L278done:
	movl	%r12d, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	ret
	.size	firstBadVersion, .-firstBadVersion
	.section	.note.GNU-stack,"",@progbits