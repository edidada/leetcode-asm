	.text
	.globl	optimalDivision
	.type	optimalDivision, @function
optimalDivision:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	buf553(%rip), %r14
	movq	%r14, %r15
	movl	(%r12), %eax
	movq	%r15, %rdi
	call	itoa553
	movq	%rdi, %r15
	cmpl	$1, %r13d
	jle	.L553end
	movb	$47, (%r15)
	incq	%r15
	cmpl	$2, %r13d
	jne	.L553paren
	movl	4(%r12), %eax
	movq	%r15, %rdi
	call	itoa553
	movq	%rdi, %r15
	jmp	.L553end
.L553paren:
	movb	$40, (%r15)
	incq	%r15
	movl	$1, %ebx
.L553loop:
	cmpl	%r13d, %ebx
	jge	.L553closed
	movl	(%r12,%rbx,4), %eax
	movq	%r15, %rdi
	call	itoa553
	movq	%rdi, %r15
	incl	%ebx
	cmpl	%r13d, %ebx
	jge	.L553loop
	movb	$47, (%r15)
	incq	%r15
	jmp	.L553loop
.L553closed:
	movb	$41, (%r15)
	incq	%r15
.L553end:
	movb	$0, (%r15)
	movq	%r14, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	optimalDivision, .-optimalDivision

	.type	itoa553, @function
itoa553:
	testl	%eax, %eax
	jge	.L553pos
	movb	$45, (%rdi)
	incq	%rdi
	negl	%eax
.L553pos:
	leaq	tmp553+16(%rip), %rsi
	movb	$0, (%rsi)
	movl	$10, %ecx
.L553conv:
	xorl	%edx, %edx
	divl	%ecx
	addb	$48, %dl
	decq	%rsi
	movb	%dl, (%rsi)
	testl	%eax, %eax
	jnz	.L553conv
.L553copy:
	movb	(%rsi), %al
	testb	%al, %al
	jz	.L553cd
	movb	%al, (%rdi)
	incq	%rdi
	incq	%rsi
	jmp	.L553copy
.L553cd:
	ret
	.size	itoa553, .-itoa553
	.bss
	.align	32
buf553:
	.zero	512
tmp553:
	.zero	32
	.section	.note.GNU-stack,"",@progbits