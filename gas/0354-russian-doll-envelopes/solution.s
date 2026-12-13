# 354. Russian Doll Envelopes
	.text
cmp354:
	movq	(%rdi), %rax
	movq	(%rsi), %rdx
	movl	(%rax), %ecx
	movl	(%rdx), %r8d
	cmpl	%r8d, %ecx
	jne	.L354w
	movl	4(%rax), %ecx
	movl	4(%rdx), %r8d
	cmpl	%r8d, %ecx
	jle	.L354one
	movl	$-1, %eax
	ret
.L354one:
	movl	$1, %eax
	ret
.L354w:
	movl	$-1, %eax
	jl	.L354r
	movl	$1, %eax
.L354r:
	ret

	.globl	maxEnvelopes
	.type	maxEnvelopes, @function
maxEnvelopes:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movslq	%esi, %r13
	testq	%r13, %r13
	jz	.L354zero
	movq	%r12, %rdi
	movq	%r13, %rsi
	movl	$8, %edx
	leaq	cmp354(%rip), %rcx
	call	qsort@PLT
	leaq	tails354(%rip), %r14
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L354loop:
	cmpq	%r13, %rbx
	jge	.L354done
	movq	(%r12,%rbx,8), %rax
	movl	4(%rax), %r8d
	xorl	%ecx, %ecx
	movl	%r15d, %edx
.L354bin:
	cmpl	%edx, %ecx
	jge	.L354found
	leal	(%rcx,%rdx), %eax
	shrl	$1, %eax
	movslq	%eax, %r9
	cmpl	%r8d, (%r14,%r9,4)
	jl	.L354lo
	movl	%eax, %edx
	jmp	.L354bin
.L354lo:
	leal	1(%rax), %ecx
	jmp	.L354bin
.L354found:
	movslq	%ecx, %r9
	movl	%r8d, (%r14,%r9,4)
	cmpl	%r15d, %ecx
	jl	.L354next
	incl	%r15d
.L354next:
	incq	%rbx
	jmp	.L354loop
.L354done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L354zero:
	xorl	%eax, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	maxEnvelopes, .-maxEnvelopes
	.bss
	.align	4
tails354:	.zero	400020