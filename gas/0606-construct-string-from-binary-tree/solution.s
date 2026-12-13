	.text
	.globl	tree2str
	.type	tree2str, @function
tree2str:
	pushq	%rbx
	movq	%rdi, %rbx
	movl	$0, olen606(%rip)
	movq	%rbx, %rdi
	call	wr606
	movl	olen606(%rip), %eax
	leaq	out606(%rip), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rdx, %rax
	popq	%rbx
	ret
	.size	tree2str, .-tree2str

wr606:
	pushq	%rbx
	movq	%rdi, %rbx
	testq	%rbx, %rbx
	je	.L606done
	movl	(%rbx), %edi
	call	appnum606
	movq	8(%rbx), %r8
	movq	16(%rbx), %r9
	testq	%r8, %r8
	jne	.L606br
	testq	%r9, %r9
	je	.L606done
.L606br:
	movl	olen606(%rip), %eax
	leaq	out606(%rip), %rdi
	movb	$40, (%rdi,%rax)
	incl	%eax
	movl	%eax, olen606(%rip)
	movq	8(%rbx), %rdi
	call	wr606
	movl	olen606(%rip), %eax
	leaq	out606(%rip), %rdi
	movb	$41, (%rdi,%rax)
	incl	%eax
	movl	%eax, olen606(%rip)
	movq	16(%rbx), %r9
	testq	%r9, %r9
	je	.L606done
	movl	olen606(%rip), %eax
	leaq	out606(%rip), %rdi
	movb	$40, (%rdi,%rax)
	incl	%eax
	movl	%eax, olen606(%rip)
	movq	16(%rbx), %rdi
	call	wr606
	movl	olen606(%rip), %eax
	leaq	out606(%rip), %rdi
	movb	$41, (%rdi,%rax)
	incl	%eax
	movl	%eax, olen606(%rip)
.L606done:
	popq	%rbx
	ret

appnum606:
	movslq	%edi, %rax
	testl	%eax, %eax
	jns	.L606pos
	movl	olen606(%rip), %ecx
	leaq	out606(%rip), %rdx
	movb	$45, (%rdx,%rcx)
	incl	%ecx
	movl	%ecx, olen606(%rip)
	negl	%eax
.L606pos:
	leaq	tmp606(%rip), %r9
	xorl	%ecx, %ecx
.L606dig:
	xorl	%edx, %edx
	movl	$10, %r10d
	divl	%r10d
	addl	$48, %edx
	movb	%dl, (%r9,%rcx)
	incl	%ecx
	testl	%eax, %eax
	jne	.L606dig
	decl	%ecx
.L606app:
	movl	olen606(%rip), %eax
	movzbl	(%r9,%rcx), %edx
	leaq	out606(%rip), %rdi
	movb	%dl, (%rdi,%rax)
	incl	%eax
	movl	%eax, olen606(%rip)
	decl	%ecx
	jns	.L606app
	ret
	.bss
	.align	8
olen606:
	.zero	4
tmp606:
	.zero	16
out606:
	.zero	60002
	.section	.note.GNU-stack,"",@progbits
