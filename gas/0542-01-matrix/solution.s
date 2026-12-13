# LeetCode 542. 01 Matrix
# int **updateMatrix(int **mat, int matSize, int *matColSize, int *returnSize, int **returnColumnSizes)

	.text
relax542:
	movslq	%eax, %rdx
	cmpl	$-1, (%r14,%rdx,4)
	jne	.L542skip
	leal	1(%r11), %ecx
	movl	%ecx, (%r14,%rdx,4)
	movslq	%ebx, %rcx
	movl	%eax, (%r15,%rcx,4)
	incl	%ebx
.L542skip:
	ret

	.globl	updateMatrix
	.type	updateMatrix, @function
updateMatrix:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$40, %rsp

	movq	%rdi, %r12
	movl	%esi, 8(%rsp)
	movslq	(%rdx), %rax
	movl	%eax, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r8, 32(%rsp)

	movl	16(%rsp), %r13d
	movl	%esi, %eax
	imull	%r13d, %eax
	movl	%eax, (%rsp)
	leaq	d542(%rip), %r14
	leaq	q542(%rip), %r15

	xorl	%ecx, %ecx
.L542init:
	cmpl	(%rsp), %ecx
	jge	.L542initd
	movslq	%ecx, %rax
	movl	$-1, (%r14,%rax,4)
	incl	%ecx
	jmp	.L542init
.L542initd:
	xorl	%ebx, %ebx
	xorl	%r8d, %r8d
.L542r:
	cmpl	8(%rsp), %r8d
	jge	.L542rd
	xorl	%r9d, %r9d
.L542c:
	cmpl	%r13d, %r9d
	jge	.L542cd
	movslq	%r8d, %rax
	movq	(%r12,%rax,8), %rdx
	movslq	%r9d, %rax
	cmpl	$0, (%rdx,%rax,4)
	jne	.L542cn
	movl	%r8d, %eax
	imull	%r13d, %eax
	addl	%r9d, %eax
	movslq	%eax, %rdx
	movl	$0, (%r14,%rdx,4)
	movslq	%ebx, %rdx
	movl	%eax, (%r15,%rdx,4)
	incl	%ebx
.L542cn:
	incl	%r9d
	jmp	.L542c
.L542cd:
	incl	%r8d
	jmp	.L542r
.L542rd:
	xorl	%ebp, %ebp
.L542bfs:
	cmpl	%ebx, %ebp
	jge	.L542bfsd
	movslq	%ebp, %rax
	movl	(%r15,%rax,4), %r8d
	incl	%ebp
	movl	%r8d, %eax
	xorl	%edx, %edx
	divl	%r13d
	movl	%eax, %r9d
	movl	%edx, %r10d
	movslq	%r8d, %rax
	movl	(%r14,%rax,4), %r11d
	testl	%r9d, %r9d
	jz	.L542noup
	movl	%r8d, %eax
	subl	%r13d, %eax
	call	relax542
.L542noup:
	movl	%r9d, %eax
	incl	%eax
	cmpl	8(%rsp), %eax
	jge	.L542nodown
	movl	%r8d, %eax
	addl	%r13d, %eax
	call	relax542
.L542nodown:
	testl	%r10d, %r10d
	jz	.L542noleft
	movl	%r8d, %eax
	decl	%eax
	call	relax542
.L542noleft:
	movl	%r10d, %eax
	incl	%eax
	cmpl	%r13d, %eax
	jge	.L542noright
	movl	%r8d, %eax
	incl	%eax
	call	relax542
.L542noright:
	jmp	.L542bfs
.L542bfsd:
	movslq	(%rsp), %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r12
	movslq	8(%rsp), %rdi
	shlq	$3, %rdi
	call	malloc@PLT
	movq	%rax, %r13
	movslq	8(%rsp), %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %rbp

	xorl	%ecx, %ecx
.L542fill:
	cmpl	(%rsp), %ecx
	jge	.L542filld
	movslq	%ecx, %rax
	movl	(%r14,%rax,4), %edx
	movl	%edx, (%r12,%rax,4)
	incl	%ecx
	jmp	.L542fill
.L542filld:
	xorl	%ecx, %ecx
.L542rows:
	cmpl	8(%rsp), %ecx
	jge	.L542rowsd
	movl	%ecx, %eax
	imull	16(%rsp), %eax
	movslq	%eax, %rax
	leaq	(%r12,%rax,4), %rdx
	movslq	%ecx, %rax
	movq	%rdx, (%r13,%rax,8)
	movslq	%ecx, %rdx
	movl	16(%rsp), %eax
	movl	%eax, (%rbp,%rdx,4)
	incl	%ecx
	jmp	.L542rows
.L542rowsd:
	movq	24(%rsp), %rax
	movl	8(%rsp), %ecx
	movl	%ecx, (%rax)
	movq	32(%rsp), %rax
	movq	%rbp, (%rax)
	movq	%r13, %rax
	addq	$40, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	updateMatrix, .-updateMatrix

	.bss
	.align	4
d542:
	.zero	40004
q542:
	.zero	40004