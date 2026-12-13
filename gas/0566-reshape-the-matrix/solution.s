# LeetCode 566. Reshape the Matrix
# int **reshapeMatrix(int **nums, int numsSize, int *numsColSize, int r, int c,
#                     int *returnSize, int **returnColumnSizes)

	.text
	.globl	reshapeMatrix
	.type	reshapeMatrix, @function
reshapeMatrix:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$56, %rsp

	movq	%rcx, (%rsp)
	movq	%rdi, 8(%rsp)
	movq	%r8, 24(%rsp)
	movq	%r9, 32(%rsp)
	movq	104(%rsp), %rax
	movq	%rax, 40(%rsp)
	movl	(%rdx), %eax
	movq	%rax, 48(%rsp)

	movl	%esi, %eax
	movl	48(%rsp), %ecx
	imull	%ecx, %eax
	movq	%rax, 16(%rsp)
	movl	(%rsp), %ecx
	movl	24(%rsp), %edx
	imull	%edx, %ecx

	movq	32(%rsp), %rdi
	movl	$0, (%rdi)
	cmpl	%ecx, %eax
	jne	.L566null

	movl	(%rsp), %ecx
	movslq	%ecx, %rdi
	shlq	$3, %rdi
	call	malloc@PLT
	movq	%rax, %rbx

	movl	16(%rsp), %ecx
	movslq	%ecx, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r12

	movl	(%rsp), %ecx
	movslq	%ecx, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r13

	xorl	%r14d, %r14d
.L566rowptr:
	cmpl	(%rsp), %r14d
	jge	.L566ptrdone
	movl	%r14d, %eax
	imull	24(%rsp), %eax
	movslq	%eax, %rdx
	leaq	(%r12,%rdx,4), %rcx
	movslq	%r14d, %rdx
	movq	%rcx, (%rbx,%rdx,8)
	movl	24(%rsp), %eax
	movl	%eax, (%r13,%rdx,4)
	incl	%r14d
	jmp	.L566rowptr
.L566ptrdone:
	xorl	%r14d, %r14d
.L566flat:
	cmpl	16(%rsp), %r14d
	jge	.L566flatdone
	movl	%r14d, %eax
	xorl	%edx, %edx
	divl	48(%rsp)
	movq	8(%rsp), %rsi
	cltq
	movq	(%rsi,%rax,8), %rsi
	movslq	%edx, %rdx
	movl	(%rsi,%rdx,4), %eax
	movslq	%r14d, %rdx
	movl	%eax, (%r12,%rdx,4)
	incl	%r14d
	jmp	.L566flat
.L566flatdone:
	movq	32(%rsp), %rdi
	movl	(%rsp), %eax
	movl	%eax, (%rdi)
	movq	40(%rsp), %rdi
	movq	%r13, (%rdi)
	movq	%rbx, %rax
	jmp	.L566done
.L566null:
	movq	40(%rsp), %rdi
	movq	$0, (%rdi)
	xorl	%eax, %eax
.L566done:
	addq	$56, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	reshapeMatrix, .-reshapeMatrix