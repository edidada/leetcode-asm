# LeetCode 530. Minimum Absolute Difference in BST
# int getMinimumDifference(struct TreeNode *root)

	.text
in530:
	testq	%rdi, %rdi
	jz	.L530ret
	pushq	%rbx
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	in530
	movl	(%rbx), %eax
	movl	prev530(%rip), %edx
	cmpl	$-1, %edx
	je	.L530setp
	movl	%eax, %ecx
	subl	%edx, %ecx
	cmpl	min530(%rip), %ecx
	jge	.L530setp
	movl	%ecx, min530(%rip)
.L530setp:
	movl	%eax, prev530(%rip)
	movq	16(%rbx), %rdi
	call	in530
	popq	%rbx
.L530ret:
	ret

	.globl	getMinimumDifference
	.type	getMinimumDifference, @function
getMinimumDifference:
	movl	$-1, prev530(%rip)
	movl	$0x7fffffff, min530(%rip)
	call	in530
	movl	min530(%rip), %eax
	ret
	.size	getMinimumDifference, .-getMinimumDifference

	.bss
	.align	4
prev530:
	.zero	4
min530:
	.zero	4