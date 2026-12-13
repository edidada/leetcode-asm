	.text
	.globl	firstBadVersion
	.type	firstBadVersion, @function
firstBadVersion:
	pushq	%r12
	pushq	%r13
	subq	$8, %rsp
	movl	$1, %r12d
	movl	%edi, %r13d
.L278loop:
	cmpl	%r13d, %r12d
	jge	.L278done
	movl	%r13d, %r8d
	subl	%r12d, %r8d
	shrl	$1, %r8d
	addl	%r12d, %r8d
	movl	%r8d, %edi
	call	isBadVersion@PLT
	testl	%eax, %eax
	je	.L278good
	movl	%r8d, %r13d
	jmp	.L278loop
.L278good:
	leal	1(%r8), %r12d
	jmp	.L278loop
.L278done:
	movl	%r12d, %eax
	addq	$8, %rsp
	popq	%r13
	popq	%r12
	ret
	.size	firstBadVersion, .-firstBadVersion
	.section	.note.GNU-stack,"",@progbits