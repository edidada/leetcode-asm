	.text
	.globl	shortestSubarray
	.type	shortestSubarray, @function
shortestSubarray:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movslq	%edx, %r14
	leaq	pre862(%rip), %rbx
	leaq	dq862(%rip), %rbp
	movq	$0, (%rbx)
	xorl	%ecx, %ecx
.L862pre:
	cmpl	%r13d, %ecx
	jge	.L862pred
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	addq	(%rbx,%rax,8), %rdx
	movq	%rdx, 8(%rbx,%rax,8)
	incl	%ecx
	jmp	.L862pre
.L862pred:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$0, (%rbp)
	incl	%r9d
	movl	%r13d, %r15d
	incl	%r15d
	xorl	%r10d, %r10d
.L862jl:
	cmpl	%r13d, %r10d
	jg	.L862jd
.L862wh:
	cmpl	%r9d, %r8d
	jge	.L862whd
	movslq	%r8d, %rax
	movslq	(%rbp,%rax,4), %rcx
	movq	(%rbx,%r10,8), %rdx
	subq	(%rbx,%rcx,8), %rdx
	cmpq	%r14, %rdx
	jl	.L862whd
	movl	%r10d, %eax
	subl	%ecx, %eax
	cmpl	%r15d, %eax
	jge	.L862wsk
	movl	%eax, %r15d
.L862wsk:
	incl	%r8d
	jmp	.L862wh
.L862whd:
.L862wb:
	cmpl	%r9d, %r8d
	jge	.L862wbd
	movl	%r9d, %eax
	decl	%eax
	movslq	%eax, %rax
	movslq	(%rbp,%rax,4), %rcx
	movq	(%rbx,%rcx,8), %rdx
	cmpq	(%rbx,%r10,8), %rdx
	jl	.L862wbd
	decl	%r9d
	jmp	.L862wb
.L862wbd:
	movl	%r10d, (%rbp,%r9,4)
	incl	%r9d
	incl	%r10d
	jmp	.L862jl
.L862jd:
	cmpl	%r13d, %r15d
	jle	.L862fin
	movl	$-1, %r15d
.L862fin:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	shortestSubarray, .-shortestSubarray
	.bss
	.align	32
pre862:
	.zero	800008
dq862:
	.zero	400004
	.section	.note.GNU-stack,"",@progbits