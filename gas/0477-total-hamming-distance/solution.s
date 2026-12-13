# LeetCode 477. Total Hamming Distance
# int totalHammingDistance(int *nums, int numsSize)

	.text
	.globl	totalHammingDistance
	.type	totalHammingDistance, @function
totalHammingDistance:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
.L477bit:
	cmpl	$31, %r15d
	jge	.L477done
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
.L477cnt:
	cmpl	%r13d, %ebp
	jge	.L477cntd
	movslq	%ebp, %rax
	movl	(%r12,%rax,4), %edx
	movl	%r15d, %ecx
	shrl	%cl, %edx
	andl	$1, %edx
	addl	%edx, %ebx
	incl	%ebp
	jmp	.L477cnt
.L477cntd:
	movl	%r13d, %eax
	subl	%ebx, %eax
	imull	%ebx, %eax
	addl	%eax, %r14d
	incl	%r15d
	jmp	.L477bit
.L477done:
	movl	%r14d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	totalHammingDistance, .-totalHammingDistance