# LeetCode 590. N-ary Tree Postorder Traversal
# int *postorderNary(struct NaryNode *root, int *returnSize)
# 递归后序：先遍历全部 children，最后写当前结点。
# NaryNode: val 0, numChildren 4, children 8

	.text
	.globl	postorderNary
postorderNary:
	pushq	%rbx
	movq	%rsi, %rbx
	movl	$0, n590(%rip)
	call	walk590
	movl	n590(%rip), %eax
	movl	%eax, (%rbx)
	leaq	buf590(%rip), %rax
	popq	%rbx
	ret

walk590:
	testq	%rdi, %rdi
	jz	.L590_ret
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movl	4(%rdi), %r12d
	movq	8(%rdi), %rbx
	movl	(%rdi), %r14d
	xorl	%r13d, %r13d
.L590_loop:
	cmpl	%r12d, %r13d
	jge	.L590_emit
	movq	(%rbx,%r13,8), %rdi
	call	walk590
	incl	%r13d
	jmp	.L590_loop
.L590_emit:
	movl	n590(%rip), %ecx
	leaq	buf590(%rip), %rdx
	movl	%r14d, (%rdx,%rcx,4)
	incl	%ecx
	movl	%ecx, n590(%rip)
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
.L590_ret:
	ret

	.bss
	.align 4
buf590:		.zero 40000
n590:		.zero 4

	.section .note.GNU-stack,"",@progbits