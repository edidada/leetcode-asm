	.text
	.globl	firstBadVersion
	.type	firstBadVersion, @function
firstBadVersion:
	movl	$1, %ecx
	movl	%edi, %edx
.L278loop:
	cmpl	%edx, %ecx
	jge	.L278done
	movl	%edx, %r8d
	subl	%ecx, %r8d
	shrl	$1, %r8d
	addl	%ecx, %r8d
	pushq	%r8
	movl	%r8d, %edi
	call	isBadVersion@PLT
	popq	%r8
	testl	%eax, %eax
	je	.L278good
	movl	%r8d, %edx
	jmp	.L278loop
.L278good:
	leal	1(%r8), %ecx
	jmp	.L278loop
.L278done:
	movl	%ecx, %eax
	ret
	.size	firstBadVersion, .-firstBadVersion
	.section	.note.GNU-stack,"",@progbits