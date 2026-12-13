	.text
	.globl	fourSumCount
	.type	fourSumCount, @function
fourSumCount:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
	movq	%rdi, %r12
	movq	%rsi, %r13
	movq	%rdx, %r14
	movq	%rcx, %r15
	movl	%r8d, 16(%rsp)
	leaq	key454(%rip), %rdi
	movl	$262144, %ecx
	movl	$0x7fffffff, %eax
.L454init:
	movl	%eax, (%rdi)
	addq	$4, %rdi
	decl	%ecx
	jnz	.L454init
	movl	$0, (%rsp)
.L454o1:
	movl	(%rsp), %eax
	cmpl	16(%rsp), %eax
	jge	.L454o1d
	movl	$0, 4(%rsp)
.L454i1:
	movl	4(%rsp), %ecx
	cmpl	16(%rsp), %ecx
	jge	.L454i1d
	movslq	(%rsp), %rax
	movl	(%r12,%rax,4), %eax
	movslq	4(%rsp), %rcx
	addl	(%r13,%rcx,4), %eax
	call	ins454
	incl	4(%rsp)
	jmp	.L454i1
.L454i1d:
	incl	(%rsp)
	jmp	.L454o1
.L454o1d:
	movl	$0, 8(%rsp)
	movl	$0, (%rsp)
.L454o2:
	movl	(%rsp), %eax
	cmpl	16(%rsp), %eax
	jge	.L454o2d
	movl	$0, 4(%rsp)
.L454i2:
	movl	4(%rsp), %ecx
	cmpl	16(%rsp), %ecx
	jge	.L454i2d
	movslq	(%rsp), %rax
	movl	(%r14,%rax,4), %eax
	movslq	4(%rsp), %rcx
	addl	(%r15,%rcx,4), %eax
	negl	%eax
	call	get454
	addl	%eax, 8(%rsp)
	incl	4(%rsp)
	jmp	.L454i2
.L454i2d:
	incl	(%rsp)
	jmp	.L454o2
.L454o2d:
	movl	8(%rsp), %eax
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	fourSumCount, .-fourSumCount

ins454:
	movl	%eax, %r8d
	movl	$0x9e3779b1, %r9d
	imull	%r9d, %eax
	andl	$262143, %eax
	leaq	key454(%rip), %rdi
	leaq	cnt454(%rip), %rsi
.L454ins:
	movl	(%rdi,%rax,4), %edx
	cmpl	$0x7fffffff, %edx
	je	.L454new
	cmpl	%r8d, %edx
	je	.L454hit
	incl	%eax
	andl	$262143, %eax
	jmp	.L454ins
.L454new:
	movl	%r8d, (%rdi,%rax,4)
	movl	$0, (%rsi,%rax,4)
.L454hit:
	incl	(%rsi,%rax,4)
	ret

get454:
	movl	%eax, %r8d
	movl	$0x9e3779b1, %r9d
	imull	%r9d, %eax
	andl	$262143, %eax
	leaq	key454(%rip), %rdi
	leaq	cnt454(%rip), %rsi
.L454get:
	movl	(%rdi,%rax,4), %edx
	cmpl	$0x7fffffff, %edx
	je	.L454miss
	cmpl	%r8d, %edx
	je	.L454ghit
	incl	%eax
	andl	$262143, %eax
	jmp	.L454get
.L454ghit:
	movl	(%rsi,%rax,4), %eax
	ret
.L454miss:
	xorl	%eax, %eax
	ret
	.bss
	.align	32
key454:
	.zero	1048576
cnt454:
	.zero	1048576
	.section	.note.GNU-stack,"",@progbits
