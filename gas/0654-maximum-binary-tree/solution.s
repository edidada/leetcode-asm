# LeetCode 654. 最大二叉树
# struct TreeNode *constructMaximumBinaryTree(int *nums, int numsSize)
# TreeNode: val 0, left 8, right 16 (24 字节)

	.text
	.globl	constructMaximumBinaryTree
constructMaximumBinaryTree:
	movl	%esi, %edx
	decl	%edx
	xorl	%esi, %esi
	jmp	build654

# rdi = nums, esi = l, edx = r -> rax
build654:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	cmpl	%edx, %esi
	jg	.L654_null
	movl	%esi, %r13d
	movl	%edx, %r14d
	movq	%rdi, %r12
	movl	%esi, %ebx
	movl	%esi, %ebp
.L654_mx:
	incl	%ebp
	cmpl	%r14d, %ebp
	jg	.L654_got
	movl	(%r12,%rbp,4), %eax
	cmpl	(%r12,%rbx,4), %eax
	jle	.L654_mx
	movl	%ebp, %ebx
	jmp	.L654_mx
.L654_got:
	movl	$24, %edi
	call	malloc@PLT
	movq	%rax, %r15
	movl	(%r12,%rbx,4), %ecx
	movl	%ecx, (%r15)
	movq	%r12, %rdi
	movl	%r13d, %esi
	leal	-1(%rbx), %edx
	call	build654
	movq	%rax, 8(%r15)
	movq	%r12, %rdi
	leal	1(%rbx), %esi
	movl	%r14d, %edx
	call	build654
	movq	%rax, 16(%r15)
	movq	%r15, %rax
	jmp	.L654_ret
.L654_null:
	xorl	%eax, %eax
.L654_ret:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .note.GNU-stack,"",@progbits