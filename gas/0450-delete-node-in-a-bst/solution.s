# 450. Delete Node in a BST
# struct TreeNode *deleteNode450(struct TreeNode *root, int key)
	.text
	.globl	deleteNode450
	.type	deleteNode450, @function
deleteNode450:
	testq	%rdi, %rdi
	jz	.L450_null
	pushq	%rbx
	pushq	%r12
	movq	%rdi, %rbx
	movl	%esi, %r12d
	movl	(%rbx), %eax
	cmpl	%eax, %r12d
	jl	.L450_left
	jg	.L450_right
	movq	8(%rbx), %rax
	testq	%rax, %rax
	jz	.L450_useright
	movq	16(%rbx), %rax
	testq	%rax, %rax
	jz	.L450_useleft
	movq	16(%rbx), %rcx
.L450_findmin:
	movq	8(%rcx), %rdx
	testq	%rdx, %rdx
	jz	.L450_gotmin
	movq	%rdx, %rcx
	jmp	.L450_findmin
.L450_gotmin:
	movl	(%rcx), %eax
	movl	%eax, (%rbx)
	movq	16(%rbx), %rdx
	movq	%rdx, %rcx
.L450_strip:
	movq	8(%rcx), %rax
	testq	%rax, %rax
	jz	.L450_delmin
	movq	%rcx, %rdx
	movq	%rax, %rcx
	jmp	.L450_strip
.L450_delmin:
	movq	16(%rcx), %rax
	cmpq	16(%rbx), %rdx
	jne	.L450_notroot
	movq	%rax, 16(%rbx)
	jmp	.L450_retroot
.L450_notroot:
	movq	%rax, 8(%rdx)
.L450_retroot:
	movq	%rbx, %rax
	jmp	.L450_ep
.L450_useleft:
	movq	8(%rbx), %rax
	jmp	.L450_ep
.L450_useright:
	movq	16(%rbx), %rax
	jmp	.L450_ep
.L450_left:
	movq	8(%rbx), %rdi
	movl	%r12d, %esi
	call	deleteNode450
	movq	%rax, 8(%rbx)
	movq	%rbx, %rax
	jmp	.L450_ep
.L450_right:
	movq	16(%rbx), %rdi
	movl	%r12d, %esi
	call	deleteNode450
	movq	%rax, 16(%rbx)
	movq	%rbx, %rax
.L450_ep:
	popq	%r12
	popq	%rbx
	ret
.L450_null:
	xorl	%eax, %eax
	ret
	.size	deleteNode450, .-deleteNode450
	.section .note.GNU-stack,"",@progbits