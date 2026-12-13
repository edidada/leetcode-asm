	.text
	.globl	snakesAndLadders
	.type	snakesAndLadders, @function
snakesAndLadders:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	nxt909(%rip), %rbx
	movl	%r13d, %eax
	imull	%r13d, %eax
	movl	%eax, %r14d
	movl	$1, %ecx
.L909cp:
	cmpl	%r14d, %ecx
	jg	.L909cpd
	movl	%ecx, %eax
	decl	%eax
	xorl	%edx, %edx
	divl	%r13d
	movl	%edx, %r8d
	testl	$1, %eax
	jz	.L909even
	movl	%r13d, %r9d
	decl	%r9d
	subl	%r8d, %r9d
	jmp	.L909havec
.L909even:
	movl	%r8d, %r9d
.L909havec:
	movl	%r13d, %r10d
	decl	%r10d
	subl	%eax, %r10d
	movslq	%r10d, %r10
	movq	(%r12,%r10,8), %r11
	movslq	%r9d, %r9
	movl	(%r11,%r9,4), %eax
	cmpl	$-1, %eax
	jne	.L909hasval
	movl	%ecx, %eax
.L909hasval:
	movslq	%ecx, %r8
	movl	%eax, (%rbx,%r8,4)
	incl	%ecx
	jmp	.L909cp
.L909cpd:
	leaq	dist909(%rip), %rbp
	leaq	q909(%rip), %r15
	movl	%r14d, %ecx
	incl	%ecx
	movl	$-1, %eax
.L909zd:
	movl	%eax, -4(%rbp,%rcx,4)
	decl	%ecx
	jne	.L909zd
	movl	$0, 4(%rbp)
	movl	$1, (%r15)
	xorl	%r8d, %r8d
	movl	$1, %r9d
.L909bf:
	cmpl	%r9d, %r8d
	jge	.L909bfd
	movslq	%r8d, %rax
	movl	(%r15,%rax,4), %r10d
	incl	%r8d
	cmpl	%r14d, %r10d
	je	.L909bfd
	movslq	%r10d, %rax
	movl	(%rbp,%rax,4), %r11d
	movl	$1, %ecx
.L909st:
	movl	%r10d, %esi
	addl	%ecx, %esi
	cmpl	%r14d, %esi
	jg	.L909bf
	movslq	%esi, %rax
	movl	(%rbx,%rax,4), %esi
	movslq	%esi, %rdx
	cmpl	$-1, (%rbp,%rdx,4)
	jne	.L909stn
	movl	%r11d, %eax
	incl	%eax
	movl	%eax, (%rbp,%rdx,4)
	movslq	%r9d, %rax
	movl	%esi, (%r15,%rax,4)
	incl	%r9d
.L909stn:
	incl	%ecx
	cmpl	$6, %ecx
	jle	.L909st
	jmp	.L909bf
.L909bfd:
	movslq	%r14d, %rax
	movl	(%rbp,%rax,4), %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	snakesAndLadders, .-snakesAndLadders
	.bss
	.align	32
nxt909:
	.zero	1604
dist909:
	.zero	1604
q909:
	.zero	1604
	.section	.note.GNU-stack,"",@progbits