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
	movl	idx241(%rip), %edx
	movslq	%edx, %r8
	leaq	pool241(%rip), %r9
	movl	%eax, (%r9,%r8,4)
	incl	%edx
	movl	%edx, idx241(%rip)
	movl	$1, (%r15)
	leaq	(%r9,%r8,4), %rax
	jmp	.L241ret
.L241split:
	movl	idx241(%rip), %eax
	movl	%eax, (%rsp)
	movl	$0, 48(%rsp)
	movl	%r13d, 40(%rsp)
.L241outer:
	movl	40(%rsp), %eax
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
	movl	40(%rsp), %edx
	decl	%edx
	leaq	16(%rsp), %rcx
	call	rec241
	movq	%rax, 8(%rsp)
	movq	%r12, %rdi
	movl	40(%rsp), %esi
	incl	%esi
	movl	%r14d, %edx
	leaq	24(%rsp), %rcx
	call	rec241
	movq	%rax, 32(%rsp)
	xorl	%r8d, %r8d
.L241la:
	cmpl	16(%rsp), %r8d
	jge	.L241onx
	xorl	%r9d, %r9d
.L241lb:
	cmpl	24(%rsp), %r9d
	jge	.L241lbn
	movq	8(%rsp), %r10
	movslq	%r8d, %rax
	movl	(%r10,%rax,4), %eax
	movq	32(%rsp), %r11
	movslq	%r9d, %rdx
	movl	(%r11,%rdx,4), %edx
	movq	56(%rsp), %rsi
	cmpb	$43, %sil
	je	.L241add
	cmpb	$45, %sil
	je	.L241sub
	imull	%edx, %eax
	jmp	.L241store
.L241add:
	addl	%edx, %eax
	jmp	.L241store
.L241sub:
	subl	%edx, %eax
.L241store:
	movl	idx241(%rip), %ecx
	movslq	%ecx, %rdi
	leaq	pool241(%rip), %r11
	movl	%eax, (%r11,%rdi,4)
	incl	%ecx
	movl	%ecx, idx241(%rip)
	incl	48(%rsp)
	incl	%r9d
	jmp	.L241lb
.L241lbn:
	incl	%r8d
	jmp	.L241la
.L241onx:
	incl	40(%rsp)
	jmp	.L241outer
.L241outerd:
	movl	48(%rsp), %eax
	movl	%eax, (%r15)
	movl	(%rsp), %eax
	movslq	%eax, %rax
	leaq	pool241(%rip), %r9
	leaq	(%r9,%rax,4), %rax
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
	movl	$0, idx241(%rip)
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
	.bss
	.align	4
idx241:	.zero	4
pool241:	.zero	800000