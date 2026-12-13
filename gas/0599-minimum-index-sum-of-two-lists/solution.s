	.text
	.globl	findRestaurant
	.type	findRestaurant, @function
findRestaurant:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$56, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	%ecx, %r15d
	movq	%r8, 16(%rsp)
	movl	$0x7fffffff, 8(%rsp)
	movl	$0, (%rsp)
.L599p1:
	movl	(%rsp), %eax
	cmpl	%r13d, %eax
	jge	.L599p1d
	movl	$0, 4(%rsp)
.L599p1i:
	movl	4(%rsp), %ecx
	cmpl	%r15d, %ecx
	jge	.L599p1id
	movslq	(%rsp), %rax
	movq	(%r12,%rax,8), %rdi
	movslq	4(%rsp), %rcx
	movq	(%r14,%rcx,8), %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L599p1n
	movl	(%rsp), %eax
	addl	4(%rsp), %eax
	cmpl	8(%rsp), %eax
	jge	.L599p1n
	movl	%eax, 8(%rsp)
.L599p1n:
	incl	4(%rsp)
	jmp	.L599p1i
.L599p1id:
	incl	(%rsp)
	jmp	.L599p1
.L599p1d:
	movl	$0, 12(%rsp)
	movl	$0, (%rsp)
.L599p2:
	movl	(%rsp), %eax
	cmpl	%r13d, %eax
	jge	.L599p2d
	movl	$0, 4(%rsp)
.L599p2i:
	movl	4(%rsp), %ecx
	cmpl	%r15d, %ecx
	jge	.L599p2id
	movslq	(%rsp), %rax
	movq	(%r12,%rax,8), %rdi
	movslq	4(%rsp), %rcx
	movq	(%r14,%rcx,8), %rsi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L599p2n
	movl	(%rsp), %eax
	addl	4(%rsp), %eax
	cmpl	8(%rsp), %eax
	jne	.L599p2n
	movl	12(%rsp), %ecx
	leaq	res599(%rip), %rdx
	movslq	(%rsp), %rax
	movl	%eax, (%rdx,%rcx,4)
	incl	%ecx
	movl	%ecx, 12(%rsp)
.L599p2n:
	incl	4(%rsp)
	jmp	.L599p2i
.L599p2id:
	incl	(%rsp)
	jmp	.L599p2
.L599p2d:
	movq	16(%rsp), %rdx
	movl	12(%rsp), %eax
	movl	%eax, (%rdx)
	leaq	res599(%rip), %rax
	addq	$56, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findRestaurant, .-findRestaurant
	.bss
	.align	32
res599:
	.zero	4020
	.section	.note.GNU-stack,"",@progbits
