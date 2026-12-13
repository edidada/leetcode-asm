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
	subq	$8, %rsp
	movq	%rdi, %r12
	movl	%esi, %r13d
	movl	%r13d, %eax
	imull	%r13d, %eax
	movl	%eax, %r14d
	leaq	ds909(%rip), %rbx
	leaq	q909(%rip), %rbp
	xorl	%ecx, %ecx
.Lz:
	cmpl	%r14d, %ecx
	jg	.Lzd
	movl	$-1, (%rbx,%rcx,4)
	incl	%ecx
	jmp	.Lz
.Lzd:
	movl	$0, 4(%rbx)
	movl	$1, (%rbp)
	movq	$1, %r15
	xorl	%r8d, %r8d
.Lbfs:
	cmpq	%r15, %r8
	jge	.Lnone
	movslq	%r8d, %rax
	movl	(%rbp,%rax,4), %r9d
	incl	%r8d
	movslq	%r9d, %rax
	movl	(%rbx,%rax,4), %r10d
	leal	1(%r10d), %r11d
	movl	$1, %ecx
.Lnb:
	cmpl	$6, %ecx
	jg	.Lbfs
	leal	(%r9d,%ecx), %edx
	cmpl	%r14d, %edx
	jg	.Lbfs
	movslq	%edx, %rax
	cmpl	$-1, (%rbx,%rax,4)
	jne	.Lnb2
	movl	%edx, %r9d
	movl	%edx, %eax
	decl	%eax
	xorl	%edx, %edx
	divl	%r13d
	movl	%eax, %edi
	movl	%edx, %esi
	testl	$1, %edi
	je	.Leven
	movl	%r13d, %eax
	decl	%eax
	subl	%esi, %eax
	movl	%eax, %esi
.Leven:
	movl	%r13d, %eax
	decl	%eax
	subl	%edi, %eax
	movslq	%eax, %rax
	movq	(%r12,%rax,8), %rax
	movslq	%esi, %rsi
	movl	(%rax,%rsi,4), %eax
	movl	%r9d, %edx
	cmpl	$-1, %eax
	je	.Lnb3
	movl	%eax, %edx
.Lnb3:
	movslq	%edx, %rax
	cmpl	$-1, (%rbx,%rax,4)
	jne	.Lnb2
	movl	%r11d, (%rbx,%rax,4)
	movl	%edx, (%rbp,%r15,4)
	incq	%r15
	cmpl	%r14d, %edx
	jne	.Lnb2
	movl	%r11d, %eax
	jmp	.Lret
.Lnb2:
	incl	%ecx
	jmp	.Lnb
.Lnone:
	movl	$-1, %eax
.Lret:
	addq	$8, %rsp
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
ds909:
	.zero	8192
q909:
	.zero	8192
	.section	.note.GNU-stack,"",@progbits
