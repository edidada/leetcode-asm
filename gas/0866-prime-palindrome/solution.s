	.text
	.globl	primePalindrome
	.type	primePalindrome, @function
primePalindrome:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movl	%edi, %r12d
	cmpl	$2, %r12d
	jge	.L866next
	movl	$2, %r12d
.L866next:
	movl	%r12d, %eax
	xorl	%r13d, %r13d
.L866rev:
	testl	%eax, %eax
	je	.L866revd
	movl	$10, %ecx
	xorl	%edx, %edx
	divl	%ecx
	imull	$10, %r13d, %r13d
	addl	%edx, %r13d
	jmp	.L866rev
.L866revd:
	cmpl	%r12d, %r13d
	jne	.L866inc
	movl	$2, %r8d
.L866pt:
	movl	%r8d, %eax
	imull	%r8d, %eax
	cmpl	%r12d, %eax
	jg	.L866hit
	movl	%r12d, %eax
	xorl	%edx, %edx
	divl	%r8d
	testl	%edx, %edx
	je	.L866inc
	incl	%r8d
	jmp	.L866pt
.L866hit:
	movl	%r12d, %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L866inc:
	incl	%r12d
	jmp	.L866next
	.size	primePalindrome, .-primePalindrome
	.section	.note.GNU-stack,"",@progbits