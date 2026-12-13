# LeetCode 589. N-ary Tree Preorder Traversal
# int *preorderNary(struct NaryNode *root, int *returnSize)
# 递归先序：先写当前结点，再从左到右遍历 children。
# NaryNode: val 0, numChildren 4, children 8

	.text
	.globl	preorderNary
preorderNary:
	pushq	%rbx
	movq	%rsi, %rbx
	movl	$0, n589(%rip)
	call	walk589
	movl	n589(%rip), %eax
	movl	%eax, (%rbx)
	leaq	buf589(%rip), %rax
	popq	%rbx
	ret

walk589:
	testq	%rdi, %rdi
	jz	.L589_ret
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movl	(%rdi), %eax
	movl	n589(%rip), %ecx
	leaq	buf589(%rip), %rdx
	movl	%eax, (%rdx,%rcx,4)
	incl	%ecx
	movl	%ecx, n589(%rip)
	movl	4(%rdi), %r12d
	movq	8(%rdi), %rbx
	xorl	%r13d, %r13d
.L589_loop:
	cmpl	%r12d, %r13d
	jge	.L589_done
	movq	(%rbx,%r13,8), %rdi
	call	walk589
	incl	%r13d
	jmp	.L589_loop
.L589_done:
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
.L589_ret:
	ret

	.bss
	.align 4
buf589:		.zero 40000
n589:		.zero 4

	.section .note.GNU-stack,"",@progbits