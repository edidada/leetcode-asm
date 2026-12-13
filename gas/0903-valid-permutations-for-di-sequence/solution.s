	.text
	.globl	numPermsDISequence
	.type	numPermsDISequence, @function
numPermsDISequence:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	leaq	dp903(%rip), %rbx
	leaq	nx903(%rip), %rbp
	movl	$1, (%rbx)
	xorl	%r13d, %r13d
	movl	$1000000007, %r14d
.L903lp:
	movzbl	(%r12,%r13), %eax
	testb	%al, %al
	je	.L903d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	cmpb	$73, %al
	jne	.L903down
.L903up:
	movl	%r9d, (%rbp,%rcx,4)
	addl	(%rbx,%rcx,4), %r9d
	cmpl	%r14d, %r9d
	jb	.L903upn
	subl	%r14d, %r9d
.L903upn:
	incl	%ecx
	cmpl	%r13d, %ecx
	jle	.L903up
	movl	%r9d, (%rbp,%rcx,4)
	jmp	.L903sw
.L903down:
	xorl	%r9d, %r9d
	movl	%r13d, %ecx
.L903dl:
	addl	(%rbx,%rcx,4), %r9d
	cmpl	%r14d, %r9d
	jb	.L903dln
	subl	%r14d, %r9d
.L903dln:
	movl	%r9d, (%rbp,%rcx,4)
	decl	%ecx
	jns	.L903dl
.L903sw:
	movq	%rbx, %rax
	movq	%rbp, %rbx
	movq	%rax, %rbp
	incl	%r13d
	jmp	.L903lp
.L903d:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L903sm:
	cmpl	%r13d, %ecx
	jg	.L903smd
	addl	(%rbx,%rcx,4), %r9d
	cmpl	%r14d, %r9d
	jb	.L903smn
	subl	%r14d, %r9d
.L903smn:
	incl	%ecx
	jmp	.L903sm
.L903smd:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numPermsDISequence, .-numPermsDISequence
	.bss
	.align	32
dp903:
	.zero	1208
nx903:
	.zero	1208
	.section	.note.GNU-stack,"",@progbits