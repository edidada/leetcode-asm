# 241. Different Ways to Add Parentheses
	.text
rec241:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$72, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	movq	%rcx, %r15
	movl	%r13d, %ebx
	xorl	%ebp, %ebp
.L241scan:
	cmpl	%r14d, %ebx
	jg	.L241scand
	movslq	%ebx, %rax
	movzbl	(%r12,%rax), %eax
	cmpb	$43, %al
	je	.L241has
	cmpb	$45, %al
	je	.L241has
	cmpb	$42, %al
	jne	.L241sn
.L241has:
	movl	$1, %ebp
	jmp	.L241scand
.L241sn:
	incl	%ebx
	jmp	.L241scan
.L241scand:
	testl	%ebp, %ebp
	jnz	.L241split
	xorl	%eax, %eax
	movl	%r13d, %ebx
.L241pnum:
	cmpl	%r14d, %ebx
	jg	.L241pnumd
	imull	$10, %eax, %eax
	movslq	%ebx, %rdx
	movzbl	(%r12,%rdx), %edx
	subl	$48, %edx
	addl	%edx, %eax
	incl	%ebx
	jmp	.L241pnum
.L241pnumd:
	movl	%eax, 64(%rsp)
	movl	$4, %edi
	call	malloc@PLT
	movl	64(%rsp), %edx
	movl	%edx, (%rax)
	movl	$1, (%r15)
	jmp	.L241ret
.L241split:
	movq	$0, (%rsp)
	movl	$0, 48(%rsp)
	movl	%r13d, 8(%rsp)
	xorl	%ebx, %ebx
.L241outer:
	movl	8(%rsp), %eax
	cmpl	%r14d, %eax
	jg	.L241outerd
	cltq
	movzbl	(%r12,%rax), %ecx
	cmpb	$43, %cl
	je	.L241op
	cmpb	$45, %cl
	je	.L241op
	cmpb	$42, %cl
	jne	.L241onx
.L241op:
	movq	%rcx, 56(%rsp)
	movq	%r12, %rdi
	movl	%r13d, %esi
	movl	8(%rsp), %edx
	decl	%edx
	leaq	16(%rsp), %rcx
	call	rec241
	movq	%rax, 32(%rsp)
	movq	%r12, %rdi
	movl	8(%rsp), %esi
	incl	%esi
	movl	%r14d, %edx
	leaq	24(%rsp), %rcx
	call	rec241
	movq	%rax, 40(%rsp)
	movl	16(%rsp), %eax
	imull	24(%rsp), %eax
	addl	48(%rsp), %eax
	movslq	%eax, %rsi
	cmpq	(%rsp), %rsi
	jle	.L241havecap
	leal	8(%rax,%rax), %edx
	movslq	%edx, %rdx
	movq	%rdx, (%rsp)
	movq	%rbx, %rdi
	movslq	%edx, %rsi
	shlq	$2, %rsi
	call	realloc@PLT
	movq	%rax, %rbx
.L241havecap:
	xorl	%r8d, %r8d
.L241la:
	cmpl	16(%rsp), %r8d
	jge	.L241lan
	movq	32(%rsp), %r10
	movslq	%r8d, %rax
	movl	(%r10,%rax,4), %eax
	xorl	%r9d, %r9d
.L241lb:
	cmpl	24(%rsp), %r9d
	jge	.L241lbn
	movq	40(%rsp), %r11
	movslq	%r9d, %rdx
	movl	(%r11,%rdx,4), %edx
	movq	56(%rsp), %rsi
	cmpb	$43, %sil
	je	.L241add
	cmpb	$45, %sil
	je	.L241sub
	imull	%edx, %eax
	jmp	.L241st
.L241add:
	addl	%edx, %eax
	jmp	.L241st
.L241sub:
	subl	%edx, %eax
.L241st:
	movl	48(%rsp), %ecx
	movslq	%ecx, %rdi
	movl	%eax, (%rbx,%rdi,4)
	incl	%ecx
	movl	%ecx, 48(%rsp)
	incl	%r9d
	jmp	.L241lb
.L241lbn:
	incl	%r8d
	jmp	.L241la
.L241lan:
	movq	32(%rsp), %rdi
	call	free@PLT
	movq	40(%rsp), %rdi
	call	free@PLT
.L241onx:
	incl	8(%rsp)
	jmp	.L241outer
.L241outerd:
	movl	48(%rsp), %eax
	movl	%eax, (%r15)
	movq	%rbx, %rax
.L241ret:
	addq	$72, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.globl	diffWaysToCompute
	.type	diffWaysToCompute, @function
diffWaysToCompute:
	pushq	%rbx
	pushq	%r12
	subq	$24, %rsp
	movq	%rdi, %r12
	movq	%rsi, %rbx
	xorl	%edx, %edx
.L241len:
	cmpb	$0, (%r12,%rdx)
	je	.L241lend
	incl	%edx
	jmp	.L241len
.L241lend:
	decl	%edx
	movq	%r12, %rdi
	xorl	%esi, %esi
	movq	%rsp, %rcx
	call	rec241
	movl	(%rsp), %ecx
	movl	%ecx, (%rbx)
	addq	$24, %rsp
	popq	%r12
	popq	%rbx
	ret
	.size	diffWaysToCompute, .-diffWaysToCompute