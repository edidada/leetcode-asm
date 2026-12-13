# LeetCode 410. Split Array Largest Sum
# int splitArray(int *nums, int numsSize, int k)

	.text
	.globl	splitArray
	.type	splitArray, @function
splitArray:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	movslq	%edx, %r14

	xorq	%rbx, %rbx
	xorq	%rbp, %rbp
	xorl	%ecx, %ecx
.L410a:
	cmpl	%r13d, %ecx
	jge	.L410ad
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	addq	%rdx, %rbp
	cmpq	%rbx, %rdx
	jle	.L410an
	movq	%rdx, %rbx
.L410an:
	incl	%ecx
	jmp	.L410a
.L410ad:
	movq	%rbp, %r15
	incq	%r15
.L410bs:
	cmpq	%r15, %rbx
	jge	.L410done
	movq	%rbx, %rax
	addq	%r15, %rax
	shrq	$1, %rax
	movq	%rax, %r8
	xorl	%ecx, %ecx
	xorq	%r9, %r9
	movl	$1, %r10d
.L410f:
	cmpl	%r13d, %ecx
	jge	.L410fd
	movslq	%ecx, %rax
	movslq	(%r12,%rax,4), %rdx
	addq	%rdx, %r9
	cmpq	%r8, %r9
	jle	.L410fn
	incl	%r10d
	movq	%rdx, %r9
.L410fn:
	incl	%ecx
	jmp	.L410f
.L410fd:
	cmpq	%r14, %r10
	jg	.L410small
	movq	%r8, %r15
	jmp	.L410bs
.L410small:
	leaq	1(%r8), %rbx
	jmp	.L410bs
.L410done:
	movq	%rbx, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	splitArray, .-splitArray