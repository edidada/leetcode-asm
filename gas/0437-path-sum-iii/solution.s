# 437. Path Sum III
# int pathSum437(struct TreeNode *root, int targetSum)
	.text
	.globl	pathSum437
	.type	pathSum437, @function
.L437_down:
	testq	%rdi, %rdi
	jz	.L437_zero
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %rbx
	movl	%esi, %r12d
	xorl	%r13d, %r13d
	movl	(%rbx), %eax
	cmpl	%r12d, %eax
	jne	.L437_nocount
	movl	$1, %r13d
.L437_nocount:
	movq	8(%rbx), %rdi
	movl	%r12d, %esi
	subl	(%rbx), %esi
	call	.L437_down
	addl	%eax, %r13d
	movq	16(%rbx), %rdi
	movl	%r12d, %esi
	subl	(%rbx), %esi
	call	.L437_down
	addl	%eax, %r13d
	movl	%r13d, %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L437_zero:
	xorl	%eax, %eax
	ret
pathSum437:
	testq	%rdi, %rdi
	jz	.L437_null
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %rbx
	movl	%esi, %r12d
	xorl	%r13d, %r13d
	movq	%rbx, %rdi
	movl	%r12d, %esi
	call	.L437_down
	addl	%eax, %r13d
	movq	8(%rbx), %rdi
	movl	%r12d, %esi
	call	pathSum437
	addl	%eax, %r13d
	movq	16(%rbx), %rdi
	movl	%r12d, %esi
	call	pathSum437
	addl	%eax, %r13d
	movl	%r13d, %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L437_null:
	xorl	%eax, %eax
	ret
	.size	pathSum437, .-pathSum437
	.section .note.GNU-stack,"",@progbits