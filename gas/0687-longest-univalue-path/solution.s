	.text
	.globl	longestUnivaluePath
	.type	longestUnivaluePath, @function
longestUnivaluePath:
	movl	$0, g687(%rip)
	testq	%rdi, %rdi
	jz	.L687zero
	call	dfs687
	movl	g687(%rip), %eax
	ret
.L687zero:
	xorl	%eax, %eax
	ret
	.size	longestUnivaluePath, .-longestUnivaluePath

	.globl	dfs687
	.type	dfs687, @function
dfs687:
	testq	%rdi, %rdi
	jz	.L687r0
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$8, %rsp
	movq	%rdi, %rbx
	xorl	%r12d, %r12d
	xorl	%r13d, %r13d
	movq	8(%rbx), %r14
	testq	%r14, %r14
	jz	.L687l0
	movq	%r14, %rdi
	call	dfs687
	movl	%eax, %r12d
	movl	(%rbx), %ecx
	cmpl	(%r14), %ecx
	je	.L687l1
.L687l0:
	xorl	%r12d, %r12d
.L687l1:
	movq	16(%rbx), %r14
	testq	%r14, %r14
	jz	.L687r0b
	movq	%r14, %rdi
	call	dfs687
	movl	%eax, %r13d
	movl	(%rbx), %ecx
	cmpl	(%r14), %ecx
	je	.L687r1
.L687r0b:
	xorl	%r13d, %r13d
.L687r1:
	movl	%r12d, %eax
	addl	%r13d, %eax
	movl	g687(%rip), %ecx
	cmpl	%ecx, %eax
	jle	.L687nb
	movl	%eax, g687(%rip)
.L687nb:
	movl	%r12d, %eax
	cmpl	%r13d, %eax
	jge	.L687mx
	movl	%r13d, %eax
.L687mx:
	incl	%eax
	addq	$8, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L687r0:
	xorl	%eax, %eax
	ret
	.size	dfs687, .-dfs687
	.bss
	.align	32
g687:
	.zero	4
	.section	.note.GNU-stack,"",@progbits
