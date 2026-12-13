	.text
	.globl	eraseOverlapIntervals
	.type	eraseOverlapIntervals, @function
eraseOverlapIntervals:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	cmpl	$1, %r13d
	jle	.L435zero
	movl	$1, %ebx
.L435outer:
	cmpl	%r13d, %ebx
	jge	.L435sorted
	movq	(%r12,%rbx,8), %r14
	movl	%ebx, %r15d
	decl	%r15d
.L435inner:
	testl	%r15d, %r15d
	js	.L435place
	movq	(%r12,%r15,8), %rax
	movl	4(%rax), %eax
	cmpl	4(%r14), %eax
	jle	.L435place
	movq	(%r12,%r15,8), %rdx
	movslq	%r15d, %rcx
	incq	%rcx
	movq	%rdx, (%r12,%rcx,8)
	decl	%r15d
	jmp	.L435inner
.L435place:
	movslq	%r15d, %rcx
	incq	%rcx
	movq	%r14, (%r12,%rcx,8)
	incl	%ebx
	jmp	.L435outer
.L435sorted:
	movq	(%r12), %rax
	movl	4(%rax), %r14d
	xorl	%r15d, %r15d
	movl	$1, %ebx
.L435count:
	cmpl	%r13d, %ebx
	jge	.L435done
	movq	(%r12,%rbx,8), %rdx
	movl	(%rdx), %eax
	cmpl	%r14d, %eax
	jl	.L435overlap
	movl	4(%rdx), %eax
	movl	%eax, %r14d
	jmp	.L435next
.L435overlap:
	incl	%r15d
.L435next:
	incl	%ebx
	jmp	.L435count
.L435done:
	movl	%r15d, %eax
	jmp	.L435ret
.L435zero:
	xorl	%eax, %eax
.L435ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	eraseOverlapIntervals, .-eraseOverlapIntervals
	.section	.note.GNU-stack,"",@progbits