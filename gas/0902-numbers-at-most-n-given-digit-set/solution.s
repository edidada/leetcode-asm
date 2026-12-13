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
	# digits of n -> dg902[0..len-1] (most significant first)
	leaq	dg902(%rip), %rbx
	movl	%r14d, %eax
	xorl	%ecx, %ecx
.Ldv:
	xorl	%edx, %edx
	movl	$10, %esi
	divl	%esi
	movl	%edx, (%rbx,%rcx,4)
	incl	%ecx
	testl	%eax, %eax
	jne	.Ldv
	movl	%ecx, %r15d
	# reverse in place
	xorl	%ecx, %ecx
	movl	%r15d, %edx
	decl	%edx
.Lrv:
	cmpl	%edx, %ecx
	jge	.Lrvd
	movl	(%rbx,%rcx,4), %eax
	movl	(%rbx,%rdx,4), %esi
	movl	%esi, (%rbx,%rcx,4)
	movl	%eax, (%rbx,%rdx,4)
	incl	%ecx
	decl	%edx
	jmp	.Lrv
.Lrvd:
	# pow[i] = m^i, i=0..len
	leaq	pw902(%rip), %rbp
	movq	$1, (%rbp)
	movslq	%r13d, %rdi
	movl	$1, %ecx
.Lpw:
	cmpl	%r15d, %ecx
	jg	.Lpwd
	movq	-8(%rbp,%rcx,8), %rax
	imulq	%rdi, %rax
	movq	%rax, (%rbp,%rcx,8)
	incl	%ecx
	jmp	.Lpw
.Lpwd:
	# sum_{k=1}^{len-1} m^k
	xorl	%r8d, %r8d
	movl	$1, %ecx
.Lsum:
	cmpl	%r15d, %ecx
	jge	.Lsumd
	movslq	%ecx, %rax
	addq	(%rbp,%rax,8), %r8
	incl	%ecx
	jmp	.Lsum
.Lsumd:
	# positions
	xorl	%r9d, %r9d
.Lpos:
	cmpl	%r15d, %r9d
	jge	.Lplus
	movl	%r15d, %eax
	decl	%eax
	subl	%r9d, %eax
	movslq	%eax, %rax
	movl	(%rbx,%rax,4), %r10d
	xorl	%r11d, %r11d
	xorl	%ecx, %ecx
.Lcnt:
	cmpl	%r13d, %ecx
	jge	.Lcntd
	movslq	%ecx, %rdx
	movq	(%r12,%rdx,8), %rdx
	movzbl	(%rdx), %esi
	subl	$48, %esi
	cmpl	%r10d, %esi
	jge	.Lcntn
	incl	%r11d
.Lcntn:
	incl	%ecx
	jmp	.Lcnt
.Lcntd:
	movslq	%r11d, %rdx
	movl	%r15d, %eax
	decl	%eax
	subl	%r9d, %eax
	movslq	%eax, %rax
	imulq	(%rbp,%rax,8), %rdx
	addq	%rdx, %r8
	# matched?
	xorl	%ecx, %ecx
.Lin:
	cmpl	%r13d, %ecx
	jge	.Lret
	movslq	%ecx, %rdx
	movq	(%r12,%rdx,8), %rdx
	movzbl	(%rdx), %esi
	subl	$48, %esi
	cmpl	%r10d, %esi
	je	.Linx
	incl	%ecx
	jmp	.Lin
.Linx:
	incl	%r9d
	jmp	.Lpos
.Lplus:
	incq	%r8
.Lret:
	movl	%r8d, %eax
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
