	.text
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
	movl	%esi, %r13d
	movl	%edx, %r14d
	movq	%rcx, %r15
	leaq	nodes863(%rip), %rbx
	leaq	par863(%rip), %rbp
	leaq	st863(%rip), %rdi
	movq	%r12, (%rbx)
	movl	$-1, (%rbp)
	leaq	l863(%rip), %rax
	movl	$-1, (%rax)
	leaq	r863(%rip), %rax
	movl	$-1, (%rax)
	movl	$0, (%rdi)
	movl	$1, %r8d
	movl	$1, %r9d
.L863wl:
	testl	%r8d, %r8d
	je	.L863wld
	decl	%r8d
	movslq	%r8d, %rax
	movl	(%rdi,%rax,4), %eax
	movslq	%eax, %rcx
	movq	(%rbx,%rcx,8), %rdx
	movq	8(%rdx), %r10
	testq	%r10, %r10
	je	.L863nl
	movslq	%r9d, %rax
	movq	%r10, (%rbx,%rax,8)
	movl	%ecx, (%rbp,%rax,4)
	leaq	l863(%rip), %rsi
	movl	%eax, (%rsi,%rcx,4)
	leaq	r863(%rip), %rsi
	movl	$-1, (%rsi,%rax,4)
	movl	%eax, (%rdi,%rax,4)
	incl	%r8d
	incl	%r9d
.L863nl:
	movq	16(%rdx), %r10
	testq	%r10, %r10
	je	.L863nr
	movslq	%r9d, %rax
	movq	%r10, (%rbx,%rax,8)
	movl	%ecx, (%rbp,%rax,4)
	leaq	r863(%rip), %rsi
	movl	%eax, (%rsi,%rcx,4)
	movl	$-1, (%rsi,%rax,4)
	movl	%eax, (%rdi,%rax,4)
	incl	%r8d
	incl	%r9d
.L863nr:
	jmp	.L863wl
.L863wld:
	movl	%r9d, (%rsp)
	xorl	%ecx, %ecx
.L863ft:
	cmpl	%r9d, %ecx
	jge	.L863ftd
	movslq	%ecx, %rax
	movq	(%rbx,%rax,8), %rdx
	movl	(%rdx), %eax
	cmpl	%r13d, %eax
	je	.L863ftd
	incl	%ecx
	jmp	.L863ft
.L863ftd:
	movl	%ecx, %r10d
	leaq	dist863(%rip), %rdi
	movl	%r9d, %ecx
	movl	$-1, %eax
.L863zd:
	movl	%eax, -4(%rdi,%rcx,4)
	decl	%ecx
	jne	.L863zd
	leaq	q863(%rip), %rsi
	movslq	%r10d, %rax
	movl	$0, (%rdi,%rax,4)
	movl	%r10d, (%rsi)
	leaq	l863(%rip), %rbx
	leaq	r863(%rip), %rbp
	leaq	par863(%rip), %r12
	xorl	%r8d, %r8d
	movl	$1, %r11d
.L863bf:
	cmpl	%r11d, %r8d
	jge	.L863bfd
	movslq	%r8d, %rax
	movl	(%rsi,%rax,4), %ecx
	incl	%r8d
	movslq	%ecx, %rax
	movl	(%rdi,%rax,4), %edx
	cmpl	%r14d, %edx
	jge	.L863bf
	movslq	%ecx, %rax
	movl	(%rbx,%rax,4), %r13d
	testl	%r13d, %r13d
	js	.L863s1
	movslq	%r13d, %rax
	cmpl	$-1, (%rdi,%rax,4)
	jne	.L863s1
	leal	1(%rdx), %r9d
	movl	%r9d, (%rdi,%rax,4)
	movslq	%r11d, %rax
	movl	%r13d, (%rsi,%rax,4)
	incl	%r11d
.L863s1:
	movslq	%ecx, %rax
	movl	(%rbp,%rax,4), %r13d
	testl	%r13d, %r13d
	js	.L863s2
	movslq	%r13d, %rax
	cmpl	$-1, (%rdi,%rax,4)
	jne	.L863s2
	leal	1(%rdx), %r9d
	movl	%r9d, (%rdi,%rax,4)
	movslq	%r11d, %rax
	movl	%r13d, (%rsi,%rax,4)
	incl	%r11d
.L863s2:
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %r13d
	testl	%r13d, %r13d
	js	.L863s3
	movslq	%r13d, %rax
	cmpl	$-1, (%rdi,%rax,4)
	jne	.L863s3
	leal	1(%rdx), %r9d
	movl	%r9d, (%rdi,%rax,4)
	movslq	%r11d, %rax
	movl	%r13d, (%rsi,%rax,4)
	incl	%r11d
.L863s3:
	jmp	.L863bf
.L863bfd:
	leaq	nodes863(%rip), %rbp
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
.L863cl:
	cmpl	(%rsp), %ecx
	jge	.L863cld
	movslq	%ecx, %rax
	cmpl	%r14d, (%rdi,%rax,4)
	jne	.L863cln
	movq	(%rbp,%rax,8), %rdx
	movl	(%rdx), %edx
	leaq	res863(%rip), %rax
	movl	%edx, (%rax,%r9,4)
	incl	%r9d
.L863cln:
	incl	%ecx
	jmp	.L863cl
.L863cld:
	movl	%r9d, (%r15)
	leaq	res863(%rip), %rax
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
nodes863:
	.zero	4008
par863:
	.zero	2004
l863:
	.zero	2004
r863:
	.zero	2004
st863:
	.zero	2004
dist863:
	.zero	2004
q863:
	.zero	2004
res863:
	.zero	2004
	.section	.note.GNU-stack,"",@progbits