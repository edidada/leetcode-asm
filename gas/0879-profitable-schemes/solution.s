	.text
	.globl	profitableSchemes
	.type	profitableSchemes, @function
profitableSchemes:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movl	%edi, %r12d
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	%ecx, %r15d
	movq	%r8, -8(%rsp)
	leaq	dp879(%rip), %rbx
	leal	1(%r13d), %eax
	imull	%r12d, %eax
	addl	%eax, %eax
	# zero dp[0 .. (n+1)*(P+1)-1]
	xorl	%ecx, %ecx
.Lz:
	cmpl	%eax, %ecx
	jge	.Lzd
	movl	$0, (%rbx,%rcx,4)
	incl	%ecx
	jmp	.Lz
.Lzd:
	movl	$1, (%rbx)
	xorl	%ebp, %ebp
.Lit:
	cmpl	%r15d, %ebp
	jge	.Litd
	movl	%r13d, %r8d
	incl	%r8d
	movslq	%ebp, %rax
	movl	(%r14,%rax,4), %r9d
	movq	-8(%rsp), %rax
	movl	(%rax,%rbp,4), %r10d
	movl	%r12d, %ecx
.Lg:
	cmpl	%r9d, %ecx
	jl	.Lgd
	# row pointers
	movl	%ecx, %eax
	imull	%r8d, %eax
	movslq	%eax, %rsi
	leaq	(%rbx,%rsi,4), %rsi
	movl	%ecx, %eax
	subl	%r9d, %eax
	imull	%r8d, %eax
	movslq	%eax, %rdi
	leaq	(%rbx,%rdi,4), %rdi
	xorl	%edx, %edx
.Lp:
	cmpl	%r13d, %edx
	jg	.Lpd
	movslq	%edx, %rax
	movl	(%rdi,%rax,4), %r11d
	testl	%r11d, %r11d
	je	.Lpn
	movl	%edx, %eax
	addl	%r10d, %eax
	cmpl	%r13d, %eax
	jle	.Lcap
	movl	%r13d, %eax
.Lcap:
	cltq
	addl	%r11d, (%rsi,%rax,4)
	cmpl	$1000000007, (%rsi,%rax,4)
	jl	.Lpn
	subl	$1000000007, (%rsi,%rax,4)
.Lpn:
	incl	%edx
	jmp	.Lp
.Lpd:
	decl	%ecx
	jmp	.Lg
.Lgd:
	incl	%ebp
	jmp	.Lit
.Litd:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.Lsum:
	cmpl	%r12d, %ecx
	jg	.Lsumd2
	movl	%r13d, %esi
	incl	%esi
	movl	%ecx, %eax
	imull	%esi, %eax
	addl	%r13d, %eax
	movslq	%eax, %rax
	movl	(%rbx,%rax,4), %eax
	addl	%eax, %r9d
	cmpl	$1000000007, %r9d
	jl	.Lsumn
	subl	$1000000007, %r9d
.Lsumn:
	incl	%ecx
	jmp	.Lsum
.Lsumd2:
	movl	%r9d, %eax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	profitableSchemes, .-profitableSchemes
	.bss
	.align	32
dp879:
	.zero	65536
	.section	.note.GNU-stack,"",@progbits
