	.text
	.globl	dailyTemperatures
	.type	dailyTemperatures, @function
dailyTemperatures:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movslq	%esi, %r13
	movl	%esi, (%rdx)
	movslq	%esi, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r15
	movslq	%r13d, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %rbx
	xorl	%ecx, %ecx
.L739z:
	cmpl	%r13d, %ecx
	jge	.L739s
	movslq	%ecx, %rax
	movl	$0, (%r15,%rax,4)
	incl	%ecx
	jmp	.L739z
.L739s:
	xorl	%r14d, %r14d
	xorl	%ecx, %ecx
.L739l:
	cmpl	%r13d, %ecx
	jge	.L739d
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %edx
.L739w:
	testl	%r14d, %r14d
	je	.L739p
	movslq	%r14d, %r8
	decq	%r8
	movslq	(%rbx,%r8,4), %r9
	movl	(%r12,%r9,4), %r10d
	cmpl	%edx, %r10d
	jge	.L739p
	movl	%ecx, %eax
	subl	%r9d, %eax
	movl	%eax, (%r15,%r9,4)
	decl	%r14d
	jmp	.L739w
.L739p:
	movslq	%r14d, %r8
	movl	%ecx, (%rbx,%r8,4)
	incl	%r14d
	incl	%ecx
	jmp	.L739l
.L739d:
	movq	%r15, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	dailyTemperatures, .-dailyTemperatures
	.section	.note.GNU-stack,"",@progbits