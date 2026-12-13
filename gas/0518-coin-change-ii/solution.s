# LeetCode 518. Coin Change II
# int change(int amount, int *coins, int coinsSize)

	.text
	.globl	change
	.type	change, @function
change:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movl	%edi, %r12d
	movq	%rsi, %r13
	movl	%edx, %r14d
	leaq	dp518(%rip), %rbx

	leal	1(%r12), %ecx
	xorl	%edx, %edx
.L518z:
	cmpl	%ecx, %edx
	jge	.L518zd
	movslq	%edx, %rax
	movl	$0, (%rbx,%rax,4)
	incl	%edx
	jmp	.L518z
.L518zd:
	movl	$1, (%rbx)
	xorl	%ebp, %ebp
.L518coin:
	cmpl	%r14d, %ebp
	jge	.L518ret
	movslq	%ebp, %rax
	movl	(%r13,%rax,4), %r8d
	movl	%r8d, %r9d
.L518j:
	cmpl	%r12d, %r9d
	jg	.L518next
	movl	%r9d, %eax
	subl	%r8d, %eax
	movslq	%eax, %rax
	movslq	%r9d, %rdx
	movl	(%rbx,%rax,4), %ecx
	addl	%ecx, (%rbx,%rdx,4)
	incl	%r9d
	jmp	.L518j
.L518next:
	incl	%ebp
	jmp	.L518coin
.L518ret:
	movslq	%r12d, %rax
	movl	(%rbx,%rax,4), %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	change, .-change

	.bss
	.align	4
dp518:
	.zero	20004