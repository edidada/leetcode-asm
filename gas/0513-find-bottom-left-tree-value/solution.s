# LeetCode 513. Find Bottom Left Tree Value
# int findBottomLeftValue(struct TreeNode *root)

	.text
	.globl	findBottomLeftValue
	.type	findBottomLeftValue, @function
findBottomLeftValue:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	leaq	q513(%rip), %r12
	movq	%rdi, (%r12)
	xorl	%r13d, %r13d
	movl	$1, %r14d
	xorl	%r15d, %r15d
.L513while:
	cmpl	%r14d, %r13d
	jge	.L513done
	movl	%r14d, %ebx
	subl	%r13d, %ebx
	movslq	%r13d, %rax
	movq	(%r12,%rax,8), %rax
	movl	(%rax), %r15d
.L513level:
	movslq	%r13d, %rax
	movq	(%r12,%rax,8), %rbp
	incl	%r13d
	movq	8(%rbp), %rdx
	testq	%rdx, %rdx
	jz	.L513nr
	movslq	%r14d, %rax
	movq	%rdx, (%r12,%rax,8)
	incl	%r14d
.L513nr:
	movq	16(%rbp), %rdx
	testq	%rdx, %rdx
	jz	.L513nl
	movslq	%r14d, %rax
	movq	%rdx, (%r12,%rax,8)
	incl	%r14d
.L513nl:
	decl	%ebx
	jnz	.L513level
	jmp	.L513while
.L513done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findBottomLeftValue, .-findBottomLeftValue

	.bss
	.align	8
q513:
	.zero	80008