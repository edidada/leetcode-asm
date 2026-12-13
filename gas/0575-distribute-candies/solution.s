# LeetCode 575. Distribute Candies
# int distributeCandies(int *candyType, int candyTypeSize)

	.text
cmp575:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret

	.globl	distributeCandies
	.type	distributeCandies, @function
distributeCandies:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$8, %rsp

	movq	%rdi, %r12
	movl	%esi, %r13d

	movq	%r12, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp575(%rip), %rcx
	call	qsort@PLT

	movl	$1, %eax
	movl	$1, %ecx
.L575count:
	cmpl	%r13d, %ecx
	jge	.L575countd
	movslq	%ecx, %rdx
	movl	(%r12,%rdx,4), %r8d
	decl	%edx
	movslq	%edx, %rdx
	cmpl	(%r12,%rdx,4), %r8d
	je	.L575next
	incl	%eax
.L575next:
	incl	%ecx
	jmp	.L575count
.L575countd:
	movl	%r13d, %ecx
	sarl	$1, %ecx
	cmpl	%ecx, %eax
	jle	.L575ret
	movl	%ecx, %eax
.L575ret:
	addq	$8, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	distributeCandies, .-distributeCandies