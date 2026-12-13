# 637. Average of Levels in Binary Tree
# double *averageOfLevels(struct TreeNode *root, int *returnSize)
# 层序 BFS，按层末尾快照切分。
	.bss
	.align 8
q637:	.space 80040
avg637:	.space 80040
	.text
	.globl	averageOfLevels
averageOfLevels:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp
	movq	%rsi, %r12
	movq	%rdi, q637(%rip)
	xorl	%r13d, %r13d
	movl	$1, %r14d
	xorl	%r15d, %r15d
.L637_level:
	cmpl	%r14d, %r13d
	jge	.L637_done
	movl	%r14d, %ebx
	xorq	%r8, %r8
	xorl	%r9d, %r9d
.L637_sumb:
	cmpl	%ebx, %r13d
	jge	.L637_sumd
	leaq	q637(%rip), %rax
	movq	(%rax,%r13,8), %rax
	incl	%r13d
	movslq	(%rax), %rcx
	addq	%rcx, %r8
	incl	%r9d
	movq	8(%rax), %rcx
	testq	%rcx, %rcx
	je	.L637_nr
	leaq	q637(%rip), %rdx
	movq	%rcx, (%rdx,%r14,8)
	incl	%r14d
.L637_nr:
	movq	16(%rax), %rcx
	testq	%rcx, %rcx
	je	.L637_sumb
	leaq	q637(%rip), %rdx
	movq	%rcx, (%rdx,%r14,8)
	incl	%r14d
	jmp	.L637_sumb
.L637_sumd:
	movq	%r8, (%rsp)
	cvtsi2sdq	(%rsp), %xmm0
	cvtsi2sdl	%r9d, %xmm1
	divsd	%xmm1, %xmm0
	leaq	avg637(%rip), %rax
	movsd	%xmm0, (%rax,%r15,8)
	incl	%r15d
	jmp	.L637_level
.L637_done:
	movl	%r15d, (%r12)
	leaq	avg637(%rip), %rax
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits