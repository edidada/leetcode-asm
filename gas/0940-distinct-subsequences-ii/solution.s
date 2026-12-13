	.text
	.globl	distinctSubseqII
	.type	distinctSubseqII, @function
distinctSubseqII:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	leaq	last940(%rip), %rbx
	movl	$26, %ecx
	xorl	%eax, %eax
.L940z:
	movq	%rax, -8(%rbx,%rcx,8)
	decl	%ecx
	jne	.L940z
	movq	$1, %r12
	movq	%rdi, %r13
.L940lp:
	movzbl	(%r13), %eax
	testb	%al, %al
	je	.L940d
	subl	$97, %eax
	movslq	%eax, %rax
	movq	(%rbx,%rax,8), %r8
	movq	%r12, %r9
	addq	%r12, %r12
	subq	%r8, %r12
	jns	.L940pos
	addq	$1000000007, %r12
.L940pos:
	cmpq	$1000000007, %r12
	jb	.L940nm
	subq	$1000000007, %r12
.L940nm:
	movq	%r9, (%rbx,%rax,8)
	incq	%r13
	jmp	.L940lp
.L940d:
	movq	%r12, %rax
	decq	%rax
	jns	.L940ok
	addq	$1000000007, %rax
.L940ok:
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	distinctSubseqII, .-distinctSubseqII
	.bss
	.align	16
last940:
	.zero	208
	.section	.note.GNU-stack,"",@progbits