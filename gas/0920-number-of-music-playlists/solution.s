	.text
	.globl	numMusicPlaylists
	.type	numMusicPlaylists, @function
numMusicPlaylists:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	movl	%esi, %r13d
	movl	%edx, %r14d
	leaq	dp920(%rip), %rbx
	movl	$101, %ecx
	xorl	%eax, %eax
.L920z:
	movq	%rax, -8(%rbx,%rcx,8)
	decl	%ecx
	jne	.L920z
	movq	$1, (%rbx)
	movl	$1, %r15d
.L920il:
	cmpl	%r13d, %r15d
	jg	.L920ild
	movl	%r15d, %r9d
	cmpl	%r12d, %r9d
	jle	.L920jm
	movl	%r12d, %r9d
.L920jm:
.L920jl:
	testl	%r9d, %r9d
	jle	.L920jld
	xorl	%r10d, %r10d
	movl	%r9d, %eax
	subl	%r14d, %eax
	jle	.L920sk
	movslq	%eax, %rax
	movq	(%rbx,%r9,8), %r10
	imulq	%rax, %r10
.L920sk:
	movl	%r12d, %eax
	subl	%r9d, %eax
	incl	%eax
	movslq	%eax, %rax
	movq	-8(%rbx,%r9,8), %r11
	imulq	%rax, %r11
	addq	%r11, %r10
	movq	%r10, %rax
	xorl	%edx, %edx
	movl	$1000000007, %ecx
	divq	%rcx
	movq	%rdx, (%rbx,%r9,8)
	decl	%r9d
	jmp	.L920jl
.L920jld:
	movq	$0, (%rbx)
	incl	%r15d
	jmp	.L920il
.L920ild:
	movq	(%rbx,%r12,8), %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	numMusicPlaylists, .-numMusicPlaylists
	.bss
	.align	32
dp920:
	.zero	808
	.section	.note.GNU-stack,"",@progbits