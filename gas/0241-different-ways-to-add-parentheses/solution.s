# 241. Different Ways to Add Parentheses
	.text
rec241:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$56, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	movq	%rcx, %r15
	movl	$16384, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	xorl	%ebp, %ebp
	movl	%r13d, (%rsp)
.L241loop:
	movl	(%rsp), %eax
	cmpl	%r14d, %eax
	jg	.L241endloop
	cltq
	movzbl	(%r12,%rax), %ecx
	cmpb	$43, %cl
	je	.L241op
	cmpb	$45, %cl
	je	.L241op
	cmpb	$42, %cl
	je	.L241op
	incl	(%rsp)
	jmp	.L241loop
.L241op:
	movq	%rcx, 40(%rsp)
	movq	%r12, %rdi
	movl	%r13d, %esi
	movl	(%rsp), %edx
	decl	%edx
	leaq	8(%rsp), %rcx
	call	rec241
	movq	%rax, 24(%rsp)
	movq	%r12, %rdi
	movl	(%rsp), %esi
	incl	%esi
	movl	%r14d, %edx
	leaq	16(%rsp), %rcx
	call	rec241
	movq	%rax, 32(%rsp)
	xorl	%r8d, %r8d
.L241la:
	cmpl	8(%rsp), %r8d
	jge	.L241lan
	movq	24(%rsp), %r10
	movslq	%r8d, %rax
	movl	(%r10,%rax,4), %eax
	movl	%eax, %ecx
	xorl	%r9d, %r9d
.L241lb:
	cmpl	16(%rsp), %r9d
	jge	.L241lbn
	movq	32(%rsp), %r11
	movslq	%r9d, %rdx
	movl	(%r11,%rdx,4), %edx
	movq	40(%rsp), %rsi
	cmpb	$43, %sil
	je	.L241add
	cmpb	$45, %sil
	je	.L241sub
	imull	%edx, %ecx
	jmp	.L241st
.L241add:
	addl	%edx, %ecx
	jmp	.L241st
.L241sub:
	subl	%edx, %ecx
.L241st:
	movslq	%ebp, %rdi
	movl	%ecx, (%rbx,%rdi,4)
	incl	%ebp
	incl	%r9d
	jmp	.L241lb
.L241lbn:
	incl	%r8d
	jmp	.L241la
.L241lan:
	incl	(%rsp)
	jmp	.L241loop
.L241endloop:
	testl	%ebp, %ebp
	jnz	.L241store
	xorl	%eax, %eax
	movl	%r13d, %ecx
.L241pn:
	cmpl	%r14d, %ecx
	jg	.L241pnd
	imull	$10, %eax, %eax
	movslq	%ecx, %rdx
	movzbl	(%r12,%rdx), %edx
	subl	$48, %edx
	addl	%edx, %eax
	incl	%ecx
	jmp	.L241pn
.L241pnd:
	movl	%eax, (%rbx)
	movl	$1, %ebp
.L241store:
	movl	%ebp, (%r15)
	movq	%rbx, %rax
	addq	$56, %rsp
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