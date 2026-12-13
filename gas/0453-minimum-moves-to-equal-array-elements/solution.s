# LeetCode 453. Minimum Moves to Equal Array Elements
# int minMoves(int *nums, int numsSize)

	.text
	.globl	minMoves
	.type	minMoves, @function
minMoves:
	pushq	%rbx
	pushq	%r12
	pushq	%r13

	movq	%rdi, %r12
	movl	%esi, %r13d
	movslq	(%r12), %rbx
	xorl	%ecx, %ecx
	xorq	%r8, %r8
.L453l:
	cmpl	%r13d, %ecx
	jge	.L453ld
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	addq	%rdx, %r8
	cmpq	%rbx, %rdx
	jge	.L453n
	movq	%rdx, %rbx
.L453n:
	incl	%ecx
	jmp	.L453l
.L453ld:
	movslq	%r13d, %rax
	imulq	%rbx, %rax
	subq	%rax, %r8
	movq	%r8, %rax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	minMoves, .-minMoves