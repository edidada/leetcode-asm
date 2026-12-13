# LeetCode 429. N-ary Tree Level Order Traversal
# int **levelOrderNary(struct NaryNode *root, int *returnSize, int **returnColumnSizes)
# 两遍 DFS：先统计每层结点数与前缀偏移，再按层写入连续缓冲区。
# NaryNode: val 0, numChildren 4, children 8

	.text
	.globl	levelOrderNary
levelOrderNary:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rsi, %r12
	movq	%rdx, %r13
	movq	%rdi, %rbx
	testq	%rbx, %rbx
	jne	.L429_go
	movl	$0, (%r12)
	xorl	%eax, %eax
	movq	%rax, (%r13)
	xorl	%eax, %eax
	jmp	.L429_out
.L429_go:
	movl	$0, maxD429(%rip)
	leaq	cnt429(%rip), %rdi
	xorl	%eax, %eax
	movl	$512, %ecx
	rep stosl
	movq	%rbx, %rdi
	xorl	%esi, %esi
	call	lvl_count429
	movl	maxD429(%rip), %r14d
	xorl	%r15d, %r15d
	xorl	%ecx, %ecx
.L429_off:
	cmpl	%r14d, %ecx
	jge	.L429_off_done
	leaq	off429(%rip), %rdx
	movl	%r15d, (%rdx,%rcx,4)
	leaq	cur429(%rip), %rdx
	movl	$0, (%rdx,%rcx,4)
	leaq	cnt429(%rip), %rdx
	addl	(%rdx,%rcx,4), %r15d
	incl	%ecx
	jmp	.L429_off
.L429_off_done:
	movl	%r15d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, pool429(%rip)
	movq	%rbx, %rdi
	xorl	%esi, %esi
	call	lvl_fill429
	movl	%r14d, %edi
	shll	$3, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, res429(%rip)
	movl	%r14d, %edi
	shll	$2, %edi
	movl	%edi, %edi
	call	malloc@PLT
	movq	%rax, cols429(%rip)
	xorl	%ecx, %ecx
.L429_build:
	cmpl	%r14d, %ecx
	jge	.L429_built
	movq	res429(%rip), %rdx
	leaq	off429(%rip), %r9
	movl	(%r9,%rcx,4), %eax
	movq	pool429(%rip), %r8
	leaq	(%r8,%rax,4), %r8
	movq	%r8, (%rdx,%rcx,8)
	movq	cols429(%rip), %rdx
	leaq	cnt429(%rip), %r9
	movl	(%r9,%rcx,4), %eax
	movl	%eax, (%rdx,%rcx,4)
	incl	%ecx
	jmp	.L429_build
.L429_built:
	movl	%r14d, (%r12)
	movq	cols429(%rip), %rdx
	movq	%rdx, (%r13)
	movq	res429(%rip), %rax
.L429_out:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret

# %rdi = node, %esi = depth
lvl_count429:
	testq	%rdi, %rdi
	jz	.L429c_ret
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %rbx
	movl	%esi, %r12d
	leaq	cnt429(%rip), %rcx
	movl	(%rcx,%r12,4), %eax
	incl	%eax
	movl	%eax, (%rcx,%r12,4)
	leal	1(%r12), %eax
	cmpl	maxD429(%rip), %eax
	jle	.L429c_nomax
	movl	%eax, maxD429(%rip)
.L429c_nomax:
	movl	4(%rbx), %r13d
	movq	8(%rbx), %r14
	xorl	%r15d, %r15d
.L429c_loop:
	cmpl	%r13d, %r15d
	jge	.L429c_pop
	movq	(%r14,%r15,8), %rdi
	leal	1(%r12), %esi
	call	lvl_count429
	incl	%r15d
	jmp	.L429c_loop
.L429c_pop:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
.L429c_ret:
	ret

# %rdi = node, %esi = depth
lvl_fill429:
	testq	%rdi, %rdi
	jz	.L429f_ret
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %rbx
	movl	%esi, %r12d
	leaq	off429(%rip), %rdx
	movl	(%rdx,%r12,4), %eax
	leaq	cur429(%rip), %rdx
	movl	(%rdx,%r12,4), %ecx
	addl	%ecx, %eax
	incl	%ecx
	movl	%ecx, (%rdx,%r12,4)
	movq	pool429(%rip), %rdx
	movl	(%rbx), %ecx
	movl	%ecx, (%rdx,%rax,4)
	movl	4(%rbx), %r13d
	movq	8(%rbx), %r14
	xorl	%r15d, %r15d
.L429f_loop:
	cmpl	%r13d, %r15d
	jge	.L429f_pop
	movq	(%r14,%r15,8), %rdi
	leal	1(%r12), %esi
	call	lvl_fill429
	incl	%r15d
	jmp	.L429f_loop
.L429f_pop:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
.L429f_ret:
	ret

	.bss
	.align 4
cnt429:		.zero 2048
off429:		.zero 2048
cur429:		.zero 2048
maxD429:	.zero 4
	.align 8
pool429:	.zero 8
res429:		.zero 8
cols429:	.zero 8

	.section .note.GNU-stack,"",@progbits
