# 368. Largest Divisible Subset
	.text
cmp368:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	ret
	.globl	largestDivisibleSubset
	.type	largestDivisibleSubset, @function
largestDivisibleSubset:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	movq	%rdx, %r14
	movl	$0, (%r14)
	testl	%r13d, %r13d
	jz	.L368null
	movq	%r12, %rdi
	movslq	%r13d, %rsi
	movl	$4, %edx
	leaq	cmp368(%rip), %rcx
	call	qsort@PLT
	leaq	dp368(%rip), %r15
	leaq	pre368(%rip), %rbx
	xorl	%ecx, %ecx
.L368init:
	cmpl	%r13d, %ecx
	jge	.L368initd
	movslq	%ecx, %rax
	movl	$1, (%r15,%rax,4)
	movl	$-1, (%rbx,%rax,4)
	incl	%ecx
	jmp	.L368init
.L368initd:
	movl	$1, %ecx
.L368outer:
	cmpl	%r13d, %ecx
	jge	.L368outerd
	movslq	%ecx, %rax
	movl	(%r12,%rax,4), %r8d
	xorl	%r11d, %r11d
.L368inner:
	cmpl	%ecx, %r11d
	jge	.L368innerd
	movslq	%r11d, %r9
	movl	(%r12,%r9,4), %r10d
	movl	%r8d, %eax
	xorl	%edx, %edx
	divl	%r10d
	testl	%edx, %edx
	jnz	.L368nextj
	movslq	%r11d, %rax
	movl	(%r15,%rax,4), %edx
	incl	%edx
	movslq	%ecx, %rax
	cmpl	(%r15,%rax,4), %edx
	jle	.L368nextj
	movl	%edx, (%r15,%rax,4)
	movslq	%r11d, %rax
	movl	%eax, (%rbx,%rcx,4)
.L368nextj:
	incl	%r11d
	jmp	.L368inner
.L368innerd:
	incl	%ecx
	jmp	.L368outer
.L368outerd:
	movl	(%r15), %edx
	xorl	%r8d, %r8d
	movl	$1, %ecx
.L368find:
	cmpl	%r13d, %ecx
	jge	.L368findd
	movslq	%ecx, %rax
	cmpl	%edx, (%r15,%rax,4)
	jle	.L368fn
	movl	(%r15,%rax,4), %edx
	movl	%ecx, %r8d
.L368fn:
	incl	%ecx
	jmp	.L368find
.L368findd:
	movslq	%r8d, %rax
	movl	(%r15,%rax,4), %ecx
	movl	%ecx, (%r14)
	movslq	%ecx, %rdi
	shlq	$2, %rdi
	call	malloc@PLT
	movq	%rax, %r9
	movl	(%r14), %r10d
	decl	%r10d
	movl	%r8d, %r11d
.L368fill:
	cmpl	$-1, %r11d
	je	.L368filld
	movslq	%r11d, %rax
	movl	(%r12,%rax,4), %edx
	movslq	%r10d, %rcx
	movl	%edx, (%r9,%rcx,4)
	decl	%r10d
	movl	(%rbx,%rax,4), %edx
	movl	%edx, %r11d
	jmp	.L368fill
.L368filld:
	movq	%r9, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L368null:
	xorl	%eax, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	largestDivisibleSubset, .-largestDivisibleSubset
	.bss
	.align	4
dp368:	.zero	8192
pre368:	.zero	8192