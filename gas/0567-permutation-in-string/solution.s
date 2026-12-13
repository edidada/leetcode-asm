	.text
	.globl	checkInclusion
	.type	checkInclusion, @function
checkInclusion:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movq	%rsi, %r13
	xorl	%r14d, %r14d
.L567len1:
	cmpb	$0, (%r12,%r14)
	je	.L567len1d
	incl	%r14d
	jmp	.L567len1
.L567len1d:
	xorl	%r15d, %r15d
.L567len2:
	cmpb	$0, (%r13,%r15)
	je	.L567len2d
	incl	%r15d
	jmp	.L567len2
.L567len2d:
	cmpl	%r15d, %r14d
	jg	.L567no
	testl	%r14d, %r14d
	jz	.L567yes
	leaq	c1567(%rip), %rbx
	leaq	c2567(%rip), %rbp
	xorl	%ecx, %ecx
.L567z:
	movl	$0, (%rbx,%rcx,4)
	movl	$0, (%rbp,%rcx,4)
	incl	%ecx
	cmpl	$26, %ecx
	jl	.L567z
	xorl	%ecx, %ecx
.L567c1:
	cmpl	%r14d, %ecx
	jge	.L567c1d
	movzbl	(%r12,%rcx), %eax
	subl	$97, %eax
	incl	(%rbx,%rax,4)
	incl	%ecx
	jmp	.L567c1
.L567c1d:
	xorl	%ecx, %ecx
.L567c2:
	cmpl	%r14d, %ecx
	jge	.L567check
	movzbl	(%r13,%rcx), %eax
	subl	$97, %eax
	incl	(%rbp,%rax,4)
	incl	%ecx
	jmp	.L567c2
.L567check:
	call	eq567
	testl	%eax, %eax
	jnz	.L567yes
	movl	%r14d, %r8d
.L567slide:
	cmpl	%r15d, %r8d
	jge	.L567no
	movslq	%r8d, %rax
	movzbl	(%r13,%rax), %edx
	subl	$97, %edx
	movslq	%edx, %rdx
	incl	(%rbp,%rdx,4)
	movl	%r8d, %eax
	subl	%r14d, %eax
	movslq	%eax, %rax
	movzbl	(%r13,%rax), %edx
	subl	$97, %edx
	movslq	%edx, %rdx
	decl	(%rbp,%rdx,4)
	call	eq567
	testl	%eax, %eax
	jnz	.L567yes
	incl	%r8d
	jmp	.L567slide
.L567yes:
	movl	$1, %eax
	jmp	.L567ret
.L567no:
	xorl	%eax, %eax
.L567ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	checkInclusion, .-checkInclusion

	.type	eq567, @function
eq567:
	leaq	c1567(%rip), %rbx
	leaq	c2567(%rip), %rbp
	xorl	%ecx, %ecx
.L567cmp:
	cmpl	$26, %ecx
	jge	.L567eq
	movl	(%rbx,%rcx,4), %eax
	cmpl	(%rbp,%rcx,4), %eax
	jne	.L567ne
	incl	%ecx
	jmp	.L567cmp
.L567eq:
	movl	$1, %eax
	ret
.L567ne:
	xorl	%eax, %eax
	ret
	.size	eq567, .-eq567
	.bss
	.align	32
c1567:
	.zero	104
c2567:
	.zero	104
	.section	.note.GNU-stack,"",@progbits