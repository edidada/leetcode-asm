	.text
	.globl	sumSubseqWidths
	.type	sumSubseqWidths, @function
sumSubseqWidths:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r13
	movl	%esi, %r12d
	leaq	cnt891(%rip), %rbx
	leaq	pw891(%rip), %rbp
	testl	%r12d, %r12d
	jne	.L891go
	xorl	%eax, %eax
	jmp	.L891ret
.L891go:
	movl	$100002, %ecx
	xorl	%eax, %eax
.L891z:
	movl	%eax, -4(%rbx,%rcx,4)
	decl	%ecx
	jne	.L891z
	xorl	%ecx, %ecx
	movl	$1000000007, %r14d
.L891cnt:
	cmpl	%r12d, %ecx
	jge	.L891cntd
	movslq	%ecx, %rax
	movslq	(%r13,%rax,4), %rdx
	incl	(%rbx,%rdx,4)
	incl	%ecx
	jmp	.L891cnt
.L891cntd:
	movl	$1, (%rbp)
	movl	$1, %ecx
.L891pw:
	cmpl	%r12d, %ecx
	jge	.L891pwd
	movl	-4(%rbp,%rcx,4), %eax
	addl	%eax, %eax
	cmpl	%r14d, %eax
	jb	.L891pwn
	subl	%r14d, %eax
.L891pwn:
	movl	%eax, (%rbp,%rcx,4)
	incl	%ecx
	jmp	.L891pw
.L891pwd:
	xorl	%r15d, %r15d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
.L891v:
	cmpl	$100000, %r8d
	jg	.L891vd
	movl	(%rbx,%r8,4), %r10d
.L891rep:
	testl	%r10d, %r10d
	jle	.L891repd
	movslq	%r9d, %rax
	movl	(%rbp,%rax,4), %ecx
	movl	%r12d, %edx
	decl	%edx
	subl	%r9d, %edx
	movslq	%edx, %rdx
	subl	(%rbp,%rdx,4), %ecx
	jns	.L891pos
	addl	%r14d, %ecx
.L891pos:
	movslq	%r8d, %rax
	movslq	%ecx, %rcx
	imulq	%rcx, %rax
	xorl	%edx, %edx
	movl	%r14d, %ecx
	divq	%rcx
	addl	%edx, %r15d
	cmpl	%r14d, %r15d
	jb	.L891nm
	subl	%r14d, %r15d
.L891nm:
	decl	%r10d
	incl	%r9d
	jmp	.L891rep
.L891repd:
	incl	%r8d
	jmp	.L891v
.L891vd:
	movl	%r15d, %eax
.L891ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	sumSubseqWidths, .-sumSubseqWidths
	.bss
	.align	32
cnt891:
	.zero	400008
pw891:
	.zero	400008
	.section	.note.GNU-stack,"",@progbits