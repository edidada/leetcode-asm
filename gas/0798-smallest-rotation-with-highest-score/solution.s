	.text
	.globl	bestRotation
	.type	bestRotation, @function
bestRotation:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	df798(%rip), %rbx
	movl	%r13d, %ecx
	incl	%ecx
	xorl	%eax, %eax
.L798z:
	movl	%eax, -4(%rbx,%rcx,4)
	decl	%ecx
	jne	.L798z
	xorl	%r8d, %r8d
.L798wl:
	cmpl	%r13d, %r8d
	jge	.L798wld
	movslq	%r8d, %rax
	movl	(%r12,%rax,4), %r9d
	cmpl	%r9d, %r8d
	jl	.L798second
	movl	%r8d, %eax
	subl	%r9d, %eax
	movl	$1, (%rbx)
	incl	%eax
	movslq	%eax, %rax
	movl	$-1, (%rbx,%rax,4)
.L798second:
	movl	%r8d, %eax
	incl	%eax
	cmpl	%r13d, %eax
	jge	.L798next
	movl	%r13d, %ecx
	addl	%r8d, %ecx
	subl	%r9d, %ecx
	movl	%r13d, %edx
	decl	%edx
	cmpl	%edx, %ecx
	jle	.L798r2
	movl	%edx, %ecx
.L798r2:
	movslq	%eax, %rax
	movl	$1, (%rbx,%rax,4)
	movl	%ecx, %eax
	incl	%eax
	movslq	%eax, %rax
	movl	$-1, (%rbx,%rax,4)
.L798next:
	incl	%r8d
	jmp	.L798wl
.L798wld:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	movl	$-1, %r10d
.L798ps:
	cmpl	%r13d, %ecx
	jge	.L798psd
	movslq	%ecx, %rdx
	addl	(%rbx,%rdx,4), %eax
	cmpl	%r10d, %eax
	jle	.L798psn
	movl	%eax, %r10d
	movl	%ecx, %r9d
.L798psn:
	incl	%ecx
	jmp	.L798ps
.L798psd:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	bestRotation, .-bestRotation
	.bss
	.align	32
df798:
	.zero	400008
	.section	.note.GNU-stack,"",@progbits