# LeetCode 494. Target Sum
# int findTargetSumWays(int *nums, int numsSize, int target)

	.text
	.globl	findTargetSumWays
	.type	findTargetSumWays, @function
findTargetSumWays:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d

	xorl	%r15d, %r15d
	xorl	%ecx, %ecx
.L494sum:
	cmpl	%r13d, %ecx
	jge	.L494sumd
	movslq	%ecx, %rax
	addl	(%r12,%rax,4), %r15d
	incl	%ecx
	jmp	.L494sum
.L494sumd:
	movl	%r14d, %eax
	addl	%r15d, %eax
	testl	$1, %eax
	jnz	.L494zero
	sarl	$1, %eax
	js	.L494zero
	cmpl	%r15d, %eax
	jg	.L494zero
	movl	%eax, %r14d

	leaq	dp494(%rip), %rbx
	leal	1(%r14), %ecx
	xorl	%edx, %edx
.L494z:
	cmpl	%ecx, %edx
	jge	.L494zd
	movslq	%edx, %rax
	movl	$0, (%rbx,%rax,4)
	incl	%edx
	jmp	.L494z
.L494zd:
	movl	$1, (%rbx)
	xorl	%ebp, %ebp
.L494item:
	cmpl	%r13d, %ebp
	jge	.L494ret
	movslq	%ebp, %rax
	movl	(%r12,%rax,4), %r8d
	movl	%r14d, %r9d
.L494j:
	cmpl	%r8d, %r9d
	jl	.L494next
	movl	%r9d, %eax
	subl	%r8d, %eax
	movslq	%eax, %rax
	movslq	%r9d, %rdx
	movl	(%rbx,%rax,4), %ecx
	addl	%ecx, (%rbx,%rdx,4)
	decl	%r9d
	jmp	.L494j
.L494next:
	incl	%ebp
	jmp	.L494item
.L494ret:
	movslq	%r14d, %rax
	movl	(%rbx,%rax,4), %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L494zero:
	xorl	%eax, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findTargetSumWays, .-findTargetSumWays

	.bss
	.align	4
dp494:
	.zero	80004