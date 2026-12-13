	.text
	.globl	carFleet
	.type	carFleet, @function
carFleet:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movl	%edi, %r12d
	movq	%rsi, %r13
	movl	%edx, %r14d
	movq	%rcx, %r15
	leaq	pp853(%rip), %rbx
	leaq	ss853(%rip), %rbp
	xorl	%ecx, %ecx
.L853cp:
	cmpl	%r14d, %ecx
	jge	.L853srt
	movslq	%ecx, %rax
	movl	(%r13,%rax,4), %edx
	movl	(%r15,%rax,4), %r8d
	movl	%ecx, %r9d
.L853ci:
	testl	%r9d, %r9d
	je	.L853cpl
	movslq	%r9d, %r10
	decq	%r10
	movl	(%rbx,%r10,4), %eax
	cmpl	%edx, %eax
	jge	.L853cpl
	movl	%eax, 4(%rbx,%r10,4)
	movl	(%rbp,%r10,4), %eax
	movl	%eax, 4(%rbp,%r10,4)
	decl	%r9d
	jmp	.L853ci
.L853cpl:
	movslq	%r9d, %r10
	movl	%edx, (%rbx,%r10,4)
	movl	%r8d, (%rbp,%r10,4)
	incl	%ecx
	jmp	.L853cp
.L853srt:
	testl	%r14d, %r14d
	jne	.L853go
	xorl	%eax, %eax
	jmp	.L853ret
.L853go:
	movl	$1, %r8d
	xorl	%r9d, %r9d
	movl	$1, %r10d
.L853lp:
	cmpl	%r14d, %r10d
	jge	.L853fin
	movslq	%r10d, %rax
	movl	%r12d, %ecx
	subl	(%rbx,%rax,4), %ecx
	movslq	%r9d, %rdx
	movslq	%ecx, %rdi
	movl	(%rbp,%rdx,4), %ecx
	imulq	%rcx, %rdi
	movslq	%r9d, %rax
	movl	%r12d, %ecx
	subl	(%rbx,%rax,4), %ecx
	movslq	%r10d, %rax
	movl	(%rbp,%rax,4), %esi
	movslq	%ecx, %rcx
	imulq	%rsi, %rcx
	cmpq	%rcx, %rdi
	jle	.L853nx
	incl	%r8d
	movl	%r10d, %r9d
.L853nx:
	incl	%r10d
	jmp	.L853lp
.L853fin:
	movl	%r8d, %eax
.L853ret:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	carFleet, .-carFleet
	.bss
	.align	32
pp853:
	.zero	4400
ss853:
	.zero	4400
	.section	.note.GNU-stack,"",@progbits