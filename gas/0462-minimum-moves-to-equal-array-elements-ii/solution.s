# LeetCode 462. Minimum Moves to Equal Array Elements II
# int minMoves2(int *nums, int numsSize)

	.text
cmp462:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	minMoves2
	.type	minMoves2, @function
minMoves2:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%r12, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp462(%rip), %rcx
	call	qsort@PLT

	movl	%r13d, %eax
	sarl	$1, %eax
	movslq	%eax, %rax
	movslq	(%r12,%rax,4), %r14

	xorq	%rbx, %rbx
	xorl	%ecx, %ecx
.L462loop:
	cmpl	%r13d, %ecx
	jge	.L462done
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	movq	%rdx, %rax
	subq	%r14, %rax
	jns	.L462abs
	negq	%rax
.L462abs:
	addq	%rax, %rbx
	incl	%ecx
	jmp	.L462loop
.L462done:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	minMoves2, .-minMoves2