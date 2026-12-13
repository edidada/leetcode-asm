	.text
	.globl	f863_find
f863_find:
	leaq	arr863(%rip), %rdx
	xorl	%ecx, %ecx
1:	movl	n863(%rip), %eax
	cmpl	%eax, %ecx
	jge	2f
	movslq	%ecx, %rax
	cmpq	(%rdx,%rax,8), %rdi
	je	3f
	incl	%ecx
	jmp	1b
2:	movl	$-1, %eax
	ret
3:	movl	%ecx, %eax
	ret

	.globl	distanceK
	.type	distanceK, @function
distanceK:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r12
	movq	%rsi, %r13
	movl	%edx, %r14d
	movq	%rcx, %r15
	movl	$0, n863(%rip)
	leaq	sp863(%rip), %rbx
	leaq	sq863(%rip), %rbp
	movq	%r12, (%rbx)
	movl	$-1, (%rbp)
	movl	$1, %r8d
.Ldfs:
	testl	%r8d, %r8d
	je	.Ldfsd
	decl	%r8d
	movslq	%r8d, %rax
	movq	(%rbx,%rax,8), %r9
	movl	(%rbp,%rax,4), %r10d
	movl	n863(%rip), %eax
	movslq	%eax, %rax
	leaq	arr863(%rip), %rdx
	movq	%r9, (%rdx,%rax,8)
	leaq	par863(%rip), %rdx
	movl	%r10d, (%rdx,%rax,4)
	incl	%eax
	movl	%eax, n863(%rip)
	movq	8(%r9), %rdx
	testq	%rdx, %rdx
	je	1f
	movslq	%r8d, %rax
	movq	%rdx, (%rbx,%rax,8)
	movl	n863(%rip), %edx
	decl	%edx
	movl	%edx, (%rbp,%rax,4)
	incl	%r8d
1:	movq	16(%r9), %rdx
	testq	%rdx, %rdx
	je	.Ldfs
	movslq	%r8d, %rax
	movq	%rdx, (%rbx,%rax,8)
	movl	n863(%rip), %edx
	decl	%edx
	movl	%edx, (%rbp,%rax,4)
	incl	%r8d
	jmp	.Ldfs
.Ldfsd:
	movq	%r13, %rdi
	call	f863_find
	movl	%eax, %r9d
	cmpl	$-1, %r9d
	jne	1f
	xorl	%eax, %eax
	movl	$0, (%r15)
	jmp	.Lret
1:
	# dist init -1
	leaq	d863(%rip), %rbx
	movl	n863(%rip), %ecx
	xorl	%eax, %eax
.Ldz:
	cmpl	%ecx, %eax
	jge	.Ldzd
	movl	$-1, (%rbx,%rax,4)
	incl	%eax
	jmp	.Ldz
.Ldzd:
	movl	$0, (%rbx,%r9,4)
	leaq	q863(%rip), %rbp
	movl	%r9d, (%rbp)
	movl	$1, %r8d
	xorl	%r10d, %r10d
.Lbfs:
	cmpl	%r8d, %r10d
	jge	.Lbfsd
	movslq	%r10d, %rax
	movl	(%rbp,%rax,4), %r11d
	incl	%r10d
	movl	(%rbx,%r11,4), %r13d
	# neighbors: left, right, parent
	movl	$0, %r9d
.Ln3:
	cmpl	$3, %r9d
	jge	.Lbfs
	movslq	%r11d, %rax
	leaq	arr863(%rip), %rdx
	movq	(%rdx,%rax,8), %rsi
	cmpl	$0, %r9d
	jne	2f
	movq	8(%rsi), %rsi
	jmp	3f
2:	cmpl	$1, %r9d
	jne	4f
	movq	16(%rsi), %rsi
	jmp	3f
4:	leaq	par863(%rip), %rdx
	movl	(%rdx,%rax,4), %eax
	cmpl	$-1, %eax
	je	.Ln3n
	movslq	%eax, %rax
	leaq	arr863(%rip), %rdx
	movq	(%rdx,%rax,8), %rsi
3:	testq	%rsi, %rsi
	je	.Ln3n
	movq	%rsi, %rdi
	pushq	%r8
	pushq	%r9
	pushq	%r10
	pushq	%r11
	call	f863_find
	popq	%r11
	popq	%r10
	popq	%r9
	popq	%r8
	cmpl	$-1, %eax
	je	.Ln3n
	movslq	%eax, %rax
	cmpl	$-1, (%rbx,%rax,4)
	jne	.Ln3n
	leal	1(%r13d), %edx
	movl	%edx, (%rbx,%rax,4)
	movl	%eax, (%rbp,%r8,4)
	incl	%r8d
.Ln3n:
	incl	%r9d
	jmp	.Ln3
.Lbfsd:
	leaq	out863(%rip), %rbx
	xorl	%ecx, %ecx
	xorl	%esi, %esi
.Lcol:
	cmpl	%r8d, %ecx
	jge	.Lcold
	movslq	%ecx, %rax
	movl	(%rbp,%rax,4), %edx
	movslq	%edx, %rdx
	leaq	d863(%rip), %rdi
	movl	(%rdi,%rdx,4), %edi
	cmpl	%r14d, %edi
	jne	.Lcoln
	movslq	%esi, %rdi
	leaq	arr863(%rip), %r9
	movq	(%r9,%rdx,8), %r9
	movl	(%r9), %r9d
	movl	%r9d, (%rbx,%rdi,4)
	incl	%esi
.Lcoln:
	incl	%ecx
	jmp	.Lcol
.Lcold:
	movl	%esi, (%r15)
	leaq	out863(%rip), %rax
.Lret:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	distanceK, .-distanceK
	.bss
	.align	32
n863:
	.zero	8
sp863:
	.zero	8192
sq863:
	.zero	4096
arr863:
	.zero	8192
par863:
	.zero	4096
d863:
	.zero	4096
q863:
	.zero	4096
out863:
	.zero	4096
	.section	.note.GNU-stack,"",@progbits
