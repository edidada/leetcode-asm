# LeetCode 498. Diagonal Traverse
# int *findDiagonalOrder(int **mat, int matSize, int *matColSize, int *returnSize)

	.text
	.globl	findDiagonalOrder
	.type	findDiagonalOrder, @function
findDiagonalOrder:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	(%rdx), %r14d
	movq	%rcx, %r15

	movl	%r13d, %eax
	imull	%r14d, %eax
	movl	%eax, (%rsp)
	movl	%eax, (%r15)
	movslq	%eax, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %rbp

	xorl	%ebx, %ebx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	movl	$1, 8(%rsp)
.L498loop:
	cmpl	(%rsp), %ebx
	jge	.L498done
	movslq	%r8d, %rax
	movq	(%r12,%rax,8), %rdx
	movslq	%r9d, %rax
	movl	(%rdx,%rax,4), %edx
	movslq	%ebx, %rax
	movl	%edx, (%rbp,%rax,4)
	incl	%ebx
	cmpl	$0, 8(%rsp)
	je	.L498down
	testl	%r8d, %r8d
	jle	.L498upedge
	leal	1(%r9), %eax
	cmpl	%r14d, %eax
	jge	.L498upedge
	decl	%r8d
	incl	%r9d
	jmp	.L498loop
.L498upedge:
	movl	$0, 8(%rsp)
	leal	1(%r9), %eax
	cmpl	%r14d, %eax
	jge	.L498upr
	incl	%r9d
	jmp	.L498loop
.L498upr:
	incl	%r8d
	jmp	.L498loop
.L498down:
	leal	1(%r8), %eax
	cmpl	%r13d, %eax
	jge	.L498dedge
	testl	%r9d, %r9d
	jle	.L498dedge
	incl	%r8d
	decl	%r9d
	jmp	.L498loop
.L498dedge:
	movl	$1, 8(%rsp)
	leal	1(%r8), %eax
	cmpl	%r13d, %eax
	jge	.L498dright
	incl	%r8d
	jmp	.L498loop
.L498dright:
	incl	%r9d
	jmp	.L498loop
.L498done:
	movq	%rbp, %rax
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findDiagonalOrder, .-findDiagonalOrder