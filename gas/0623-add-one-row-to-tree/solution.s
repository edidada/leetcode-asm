# 623. Add One Row to Tree
# struct TreeNode *addOneRow(struct TreeNode *root, int val, int depth)
	.text
	.globl	addOneRow
.L623_rec:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %ebx
	testq	%r12, %r12
	je	.L623_out2
	cmpl	$2, %ebx
	jne	.L623_deeper
	movq	8(%r12), %rdi
	testq	%rdi, %rdi
	je	.L623_right
	movq	%rdi, (%rsp)
	movl	$24, %edi
	call	malloc@PLT
	movl	%r13d, (%rax)
	movq	(%rsp), %rcx
	movq	%rcx, 8(%rax)
	movq	$0, 16(%rax)
	movq	%rax, 8(%r12)
.L623_right:
	movq	16(%r12), %rdi
	testq	%rdi, %rdi
	je	.L623_out2
	movq	%rdi, (%rsp)
	movl	$24, %edi
	call	malloc@PLT
	movl	%r13d, (%rax)
	movq	(%rsp), %rcx
	movq	$0, 8(%rax)
	movq	%rcx, 16(%rax)
	movq	%rax, 16(%r12)
	jmp	.L623_out2
.L623_deeper:
	movq	8(%r12), %rdi
	testq	%rdi, %rdi
	je	.L623_r2
	movl	%r13d, %esi
	leal	-1(%rbx), %edx
	call	.L623_rec
.L623_r2:
	movq	16(%r12), %rdi
	testq	%rdi, %rdi
	je	.L623_out2
	movl	%r13d, %esi
	leal	-1(%rbx), %edx
	call	.L623_rec
.L623_out2:
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
addOneRow:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$16, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %ebx
	cmpl	$1, %ebx
	jne	.L623_down
	movl	$24, %edi
	call	malloc@PLT
	movl	%r13d, (%rax)
	movq	%r12, 8(%rax)
	movq	$0, 16(%rax)
	jmp	.L623_out
.L623_down:
	movq	%r12, %rdi
	movl	%r13d, %esi
	movl	%ebx, %edx
	call	.L623_rec
	movq	%r12, %rax
.L623_out:
	addq	$16, %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits