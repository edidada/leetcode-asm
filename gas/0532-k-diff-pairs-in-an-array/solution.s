# LeetCode 532. K-diff Pairs in an Array
# int findPairs(int *nums, int numsSize, int k)

	.text
cmp532:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	findPairs
	.type	findPairs, @function
findPairs:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	testl	%r14d, %r14d
	js	.L532zero

	movq	%r12, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp532(%rip), %rcx
	call	qsort@PLT

	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L532outer:
	cmpl	%r13d, %ebx
	jge	.L532done
	leal	1(%rbx), %ebp
.L532inner:
	cmpl	%r13d, %ebp
	jge	.L532adv
	movslq	%ebp, %rax
	movslq	%ebx, %rdx
	movl	(%r12,%rax,4), %ecx
	subl	(%r12,%rdx,4), %ecx
	cmpl	%r14d, %ecx
	jge	.L532chk
	incl	%ebp
	jmp	.L532inner
.L532chk:
	jne	.L532adv
	incl	%r15d
.L532adv:
	incl	%ebx
.L532skip:
	cmpl	%r13d, %ebx
	jge	.L532outer
	movslq	%ebx, %rax
	movl	(%r12,%rax,4), %ecx
	leal	-1(%rbx), %eax
	movslq	%eax, %rax
	cmpl	(%r12,%rax,4), %ecx
	jne	.L532outer
	incl	%ebx
	jmp	.L532skip
.L532done:
	movl	%r15d, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L532zero:
	xorl	%eax, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findPairs, .-findPairs