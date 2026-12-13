# LeetCode 3033. Modify the Matrix
# int **modifiedMatrix(int **matrix, int matrixSize, int *matrixColSize,
#                      int *returnSize, int **returnColumnSizes)
# 深拷贝矩阵，再把每个 -1 替换成所在列最大值。
# 栈局部：0 i, 8 returnColumnSizes 备份

	.text
	.globl	modifiedMatrix
modifiedMatrix:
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
	movq	%rcx, %rbp
	movq	%r8, 8(%rsp)

	movl	%r13d, %edi
	shll	$3, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, %r15
	movl	%r13d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movq	8(%rsp), %rcx
	movq	%rbx, (%rcx)

	movl	$0, (%rsp)
.L3033_copyloop:
	movl	(%rsp), %eax
	cmpl	%r13d, %eax
	jge	.L3033_copydone
	movl	%r14d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movl	(%rsp), %ecx
	movq	%rax, (%r15,%rcx,8)
	movl	%r14d, (%rbx,%rcx,4)
	movq	(%r12,%rcx,8), %r8
	xorl	%r9d, %r9d
.L3033_crow:
	cmpl	%r14d, %r9d
	jge	.L3033_cnext
	movl	(%r8,%r9,4), %edx
	movl	%edx, (%rax,%r9,4)
	incl	%r9d
	jmp	.L3033_crow
.L3033_cnext:
	incl	(%rsp)
	jmp	.L3033_copyloop
.L3033_copydone:
	xorl	%ecx, %ecx
.L3033_colloop:
	cmpl	%r14d, %ecx
	jge	.L3033_finish
	movl	$-2147483648, %eax
	xorl	%r9d, %r9d
.L3033_cmax:
	cmpl	%r13d, %r9d
	jge	.L3033_cmaxdone
	movq	(%r12,%r9,8), %r8
	movl	(%r8,%rcx,4), %edx
	cmpl	%eax, %edx
	jle	.L3033_cmaxnext
	movl	%edx, %eax
.L3033_cmaxnext:
	incl	%r9d
	jmp	.L3033_cmax
.L3033_cmaxdone:
	xorl	%r9d, %r9d
.L3033_cfill:
	cmpl	%r13d, %r9d
	jge	.L3033_cnext2
	movq	(%r15,%r9,8), %r8
	cmpl	$-1, (%r8,%rcx,4)
	jne	.L3033_cfnext
	movl	%eax, (%r8,%rcx,4)
.L3033_cfnext:
	incl	%r9d
	jmp	.L3033_cfill
.L3033_cnext2:
	incl	%ecx
	jmp	.L3033_colloop

.L3033_finish:
	movl	%r13d, %eax
	movl	%eax, (%rbp)
	movq	%r15, %rax
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits