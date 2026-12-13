# LeetCode 653. Two Sum IV - Input is a BST
# bool findTarget(struct TreeNode *root, int k)
# 中序遍历得到升序数组，再双指针夹逼。
# TreeNode: val 0, left 8, right 16

	.text
	.globl	findTarget
findTarget:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	movl	%esi, %r12d
	movl	$0, n653(%rip)
	call	ino653
	xorl	%eax, %eax
	movl	n653(%rip), %ecx
	decl	%ecx
	leaq	buf653(%rip), %rdx
.L653_loop:
	cmpl	%ecx, %eax
	jge	.L653_no
	movl	(%rdx,%rax,4), %esi
	addl	(%rdx,%rcx,4), %esi
	cmpl	%r12d, %esi
	je	.L653_yes
	jl	.L653_inci
	decl	%ecx
	jmp	.L653_loop
.L653_inci:
	incl	%eax
	jmp	.L653_loop
.L653_yes:
	movl	$1, %eax
	jmp	.L653_out
.L653_no:
	xorl	%eax, %eax
.L653_out:
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

ino653:
	testq	%rdi, %rdi
	jz	.L653i_ret
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	ino653
	movl	n653(%rip), %ecx
	movl	(%rbx), %eax
	leaq	buf653(%rip), %rdx
	movl	%eax, (%rdx,%rcx,4)
	incl	%ecx
	movl	%ecx, n653(%rip)
	movq	16(%rbx), %rdi
	call	ino653
	popq	%r12
	popq	%rbp
	popq	%rbx
.L653i_ret:
	ret

	.bss
	.align 4
buf653:		.zero 40000
n653:		.zero 4

	.section .note.GNU-stack,"",@progbits