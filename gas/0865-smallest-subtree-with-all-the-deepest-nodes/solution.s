	.text
	.globl	subtreeWithAllDeepest
	.type	subtreeWithAllDeepest, @function
subtreeWithAllDeepest:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	call	f865
	movq	%rdx, %rax
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	subtreeWithAllDeepest, .-subtreeWithAllDeepest
f865:
	testq	%rdi, %rdi
	je	.L865null
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %r12
	movq	8(%r12), %rdi
	call	f865
	movl	%eax, %r13d
	movq	%rdx, %rbx
	movq	16(%r12), %rdi
	call	f865
	cmpl	%eax, %r13d
	je	.L865eq
	jl	.L865right
	leal	1(%r13d), %eax
	movq	%rbx, %rdx
	jmp	.L865out
.L865right:
	incl	%eax
	jmp	.L865out
.L865eq:
	leal	1(%r13d), %eax
	movq	%r12, %rdx
.L865out:
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L865null:
	movl	$-1, %eax
	xorl	%edx, %edx
	ret
	.section	.note.GNU-stack,"",@progbits