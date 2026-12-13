# LeetCode 236. Lowest Common Ancestor of a Binary Tree
# struct TreeNode *lowestCommonAncestor(root, p, q)
# 后序递归：左右都命中则当前结点为 LCA。

	.text
	.globl	lowestCommonAncestor
lowestCommonAncestor:
	testq	%rdi, %rdi
	jz	.L236_null
	cmpq	%rsi, %rdi
	je	.L236_self
	cmpq	%rdx, %rdi
	je	.L236_self
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %rbx
	movq	%rsi, %r12
	movq	%rdx, %r13
	movq	8(%rbx), %rdi
	movq	%r12, %rsi
	movq	%r13, %rdx
	call	lowestCommonAncestor
	movq	%rax, %r14
	movq	16(%rbx), %rdi
	movq	%r12, %rsi
	movq	%r13, %rdx
	call	lowestCommonAncestor
	movq	%rax, %r15
	testq	%r14, %r14
	jz	.L236_only_right
	testq	%r15, %r15
	jz	.L236_only_left
	movq	%rbx, %rax
	jmp	.L236_pop
.L236_only_left:
	movq	%r14, %rax
	jmp	.L236_pop
.L236_only_right:
	movq	%r15, %rax
.L236_pop:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L236_null:
	xorl	%eax, %eax
	ret
.L236_self:
	movq	%rdi, %rax
	ret

	.section .note.GNU-stack,"",@progbits
