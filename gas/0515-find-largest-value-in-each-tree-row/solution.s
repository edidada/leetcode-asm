# LeetCode 515. Find Largest Value in Each Tree Row
# int *largestValues(struct TreeNode *root, int *returnSize)

	.text
	.globl	largestValues
	.type	largestValues, @function
largestValues:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp

	movq	%rdi, (%rsp)
	movq	%rsi, %r15
	movl	$40004, %edi
	call	malloc@PLT
	movq	%rax, %rbx

	leaq	q515(%rip), %r12
	xorl	%r13d, %r13d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movq	(%rsp), %rax
	testq	%rax, %rax
	jz	.L515done
	movq	%rax, (%r12)
	movl	$1, %r14d
.L515while:
	cmpl	%r14d, %r13d
	jge	.L515done
	movl	%r14d, %ecx
	subl	%r13d, %ecx
	movl	%ecx, 8(%rsp)
	movl	$0x80000000, 12(%rsp)
.L515level:
	movslq	%r13d, %rax
	movq	(%r12,%rax,8), %rdx
	incl	%r13d
	movl	(%rdx), %eax
	cmpl	12(%rsp), %eax
	jle	.L515nomax
	movl	%eax, 12(%rsp)
.L515nomax:
	movq	8(%rdx), %r8
	testq	%r8, %r8
	jz	.L515nl
	movslq	%r14d, %rax
	movq	%r8, (%r12,%rax,8)
	incl	%r14d
.L515nl:
	movq	16(%rdx), %r8
	testq	%r8, %r8
	jz	.L515nr
	movslq	%r14d, %rax
	movq	%r8, (%r12,%rax,8)
	incl	%r14d
.L515nr:
	decl	8(%rsp)
	jnz	.L515level
	movslq	%ebp, %rax
	movl	12(%rsp), %edx
	movl	%edx, (%rbx,%rax,4)
	incl	%ebp
	jmp	.L515while
.L515done:
	movl	%ebp, (%r15)
	movq	%rbx, %rax
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	largestValues, .-largestValues

	.bss
	.align	8
q515:
	.zero	80008