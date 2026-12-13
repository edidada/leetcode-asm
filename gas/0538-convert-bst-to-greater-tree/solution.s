# LeetCode 538. Convert BST to Greater Tree
# struct TreeNode *convertBST(struct TreeNode *root)

	.text
rev538:
	testq	%rdi, %rdi
	jz	.L538ret
	pushq	%rbx
	movq	%rdi, %rbx
	movq	16(%rbx), %rdi
	call	rev538
	movl	(%rbx), %eax
	addl	sum538(%rip), %eax
	movl	%eax, sum538(%rip)
	movl	%eax, (%rbx)
	movq	8(%rbx), %rdi
	call	rev538
	popq	%rbx
.L538ret:
	ret

	.globl	convertBST
	.type	convertBST, @function
convertBST:
	pushq	%rbx
	movq	%rdi, %rbx
	movl	$0, sum538(%rip)
	call	rev538
	movq	%rbx, %rax
	popq	%rbx
	ret
	.size	convertBST, .-convertBST

	.bss
	.align	4
sum538:
	.zero	4