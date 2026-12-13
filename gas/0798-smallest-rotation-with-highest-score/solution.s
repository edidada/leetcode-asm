	.text
	.globl	bestRotation
	.type	bestRotation, @function
bestRotation:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movslq	%esi, %r13
	leaq	brd(%rip), %rbx
	leaq	1(%r13), %rcx
	xorl	%eax, %eax
.Lz:
	movl	%eax, -4(%rbx,%rcx,4)
	decq	%rcx
	jne	.Lz
	xorl	%r8d, %r8d
.Lloop:
	cmpq	%r13, %r8
	jge	.Ldone
	movslq	%r8d, %rax
	movslq	(%r12,%rax,4), %r9
	cmpq	%r9, %r8
	jl	.Lsecond
	addl	$1, (%rbx)
	movq	%r8, %rcx
	subq	%r9, %rcx
	incl	%ecx
	movslq	%ecx, %rcx
	decl	(%rbx,%rcx,4)
.Lsecond:
	leaq	1(%r8), %rcx
	cmpq	%r13, %rcx
	jge	.Lnext
	movq	%r13, %rdx
	addq	%r8, %rdx
	subq	%r9, %rdx
	leaq	-1(%r13), %rax
	cmpq	%rax, %rdx
	jle	.Lr
	movq	%rax, %rdx
.Lr:
	cmpq	%rdx, %rcx
	jg	.Lnext
	addl	$1, (%rbx,%rcx,4)
	leaq	1(%rdx), %rax
	subl	$1, (%rbx,%rax,4)
.Lnext:
	incq	%r8
	jmp	.Lloop
.Ldone:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	movl	$-1, %r10d
.Lps:
	cmpq	%r13, %rcx
	jge	.Lret
	addl	(%rbx,%rcx,4), %eax
	cmpl	%r10d, %eax
	jle	.Lpsn
	movl	%eax, %r10d
	movl	%ecx, %r9d
.Lpsn:
	incq	%rcx
	jmp	.Lps
.Lret:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	bestRotation, .-bestRotation
	.bss
	.align	32
brd:
	.zero	400016
	.section	.note.GNU-stack,"",@progbits
