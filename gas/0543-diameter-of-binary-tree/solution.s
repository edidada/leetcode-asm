# LeetCode 543. Diameter of Binary Tree
# int diameterOfBinaryTree(struct TreeNode *root)

	.text
h543:
	testq	%rdi, %rdi
	jz	.L543zero
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	h543
	movl	%eax, %r12d
	movq	16(%rbx), %rdi
	call	h543
	movl	%eax, %r13d
	movl	%r12d, %edx
	addl	%r13d, %edx
	cmpl	best543(%rip), %edx
	jle	.L543nomax
	movl	%edx, best543(%rip)
.L543nomax:
	movl	%r12d, %eax
	cmpl	%r13d, %eax
	jge	.L543ret
	movl	%r13d, %eax
.L543ret:
	incl	%eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L543zero:
	xorl	%eax, %eax
	ret

	.globl	diameterOfBinaryTree
	.type	diameterOfBinaryTree, @function
diameterOfBinaryTree:
	movl	$0, best543(%rip)
	call	h543
	movl	best543(%rip), %eax
	ret
	.size	diameterOfBinaryTree, .-diameterOfBinaryTree

	.bss
	.align	4
best543:
	.zero	4