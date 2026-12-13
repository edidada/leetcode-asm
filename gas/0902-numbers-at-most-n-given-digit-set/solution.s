	.text
	.globl	atMostNGivenDigitSet
	.type	atMostNGivenDigitSet, @function
atMostNGivenDigitSet:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%edx, %r14d
	leaq	dg902(%rip), %rbx
	movl	%r14d, %eax
	xorl	%ecx, %ecx
.L902dv:
	xorl	%edx, %edx
	movl	$10, %r8d
	divl	%r8d
	movl	%edx, (%rbx,%rcx,4)
	incl	%ecx
	testl	%eax, %eax
	jne	.L902dv
	movl	%ecx, %r15d
	leaq	pw902(%rip), %rbp
	movq	$1, (%rbp)
	movslq	%r13d, %rax
	movl	$1, %ecx
.L902pw:
	cmpl	%r15d, %ecx
	jg	.L902pwd
	movq	-8(%rbp,%rcx,8), %rdx
	imulq	%rax, %rdx
	movq	%rdx, (%rbp,%rcx,8)
	incl	%ecx
	jmp	.L902pw
.L902pwd:
	xorl	%r8d, %r8d
	movl	$1, %ecx
	movl	%r15d, %edx
	decl	%edx
.L902sm:
	testl	%edx, %edx
	jle	.L902smd
	movslq	%ecx, %rax
	addq	(%rbp,%rax,8), %r8
	incl	%ecx
	decl	%edx
	jmp	.L902sm
.L902smd:
	xorl	%r9d, %r9d
.L902po:
	cmpl	%r15d, %r9d
	jge	.L902plus
	movl	%r15d, %eax
	decl	%eax
	subl	%r9d, %eax
	movslq	%eax, %rax
	movl	(%rbx,%rax,4), %r10d
	xorl	%ecx, %ecx
	xorl	%r11d, %r11d
.L902cn:
	cmpl	%r13d, %ecx
	jge	.L902cnd
	movslq	%ecx, %rdx
	movq	(%r12,%rdx,8), %rdx
	movzbl	(%rdx), %esi
	cmpl	%r10d, %esi
	jge	.L902cnx
	incl	%r11d
.L902cnx:
	incl	%ecx
	jmp	.L902cn
.L902cnd:
	movslq	%r11d, %rdx
	movslq	%r15d, %rax
	decq	%rax
	subq	%r9, %rax
	movslq	%eax, %rax
	imulq	(%rbp,%rax,8), %rdx
	addq	%rdx, %r8
	xorl	%ecx, %ecx
.L902in:
	cmpl	%r13d, %ecx
	jge	.L902inf
	movslq	%ecx, %rdx
	movq	(%r12,%rdx,8), %rdx
	movzbl	(%rdx), %esi
	cmpl	%r10d, %esi
	je	.L902inx
	incl	%ecx
	jmp	.L902in
.L902inx:
	incl	%r9d
	jmp	.L902po
.L902inf:
	movq	%r8, %rax
	jmp	.L902ret
.L902plus:
	incq	%r8
	movq	%r8, %rax
.L902ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	atMostNGivenDigitSet, .-atMostNGivenDigitSet
	.bss
	.align	32
dg902:
	.zero	64
pw902:
	.zero	128
	.section	.note.GNU-stack,"",@progbits