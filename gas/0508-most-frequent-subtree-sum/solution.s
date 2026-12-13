	.text
	.globl	findFrequentTreeSum
	.type	findFrequentTreeSum, @function
findFrequentTreeSum:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
	movq	%rsi, 8(%rsp)
	movl	$0, cnt508(%rip)
	call	sum508
	movl	cnt508(%rip), %ebp
	movl	%ebp, 16(%rsp)
	leaq	arr508(%rip), %r14
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L508f1:
	cmpl	%ebp, %ebx
	jge	.L508f1d
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %r8d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L508c1:
	cmpl	%ebp, %edx
	jge	.L508c1d
	movslq	%edx, %r9
	cmpl	%r8d, (%r14,%r9,4)
	jne	.L508c1n
	incl	%ecx
.L508c1n:
	incl	%edx
	jmp	.L508c1
.L508c1d:
	cmpl	%r15d, %ecx
	jle	.L508f1n
	movl	%ecx, %r15d
.L508f1n:
	incl	%ebx
	jmp	.L508f1
.L508f1d:
	leaq	res508(%rip), %r12
	xorl	%ebx, %ebx
	xorl	%r13d, %r13d
.L508f2:
	cmpl	%ebp, %ebx
	jge	.L508f2d
	movslq	%ebx, %rax
	movl	(%r14,%rax,4), %r8d
	xorl	%edx, %edx
.L508dup:
	cmpl	%ebx, %edx
	jge	.L508dupd
	movslq	%edx, %r9
	cmpl	%r8d, (%r14,%r9,4)
	je	.L508f2n
	incl	%edx
	jmp	.L508dup
.L508dupd:
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.L508c2:
	cmpl	%ebp, %edx
	jge	.L508c2d
	movslq	%edx, %r9
	cmpl	%r8d, (%r14,%r9,4)
	jne	.L508c2n
	incl	%ecx
.L508c2n:
	incl	%edx
	jmp	.L508c2
.L508c2d:
	cmpl	%r15d, %ecx
	jne	.L508f2n
	movslq	%r13d, %rax
	movl	%r8d, (%r12,%rax,4)
	incl	%r13d
.L508f2n:
	incl	%ebx
	jmp	.L508f2
.L508f2d:
	movq	8(%rsp), %rdx
	movl	%r13d, (%rdx)
	movq	%r12, %rax
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findFrequentTreeSum, .-findFrequentTreeSum

sum508:
	testq	%rdi, %rdi
	je	.L508zero
	pushq	%rbx
	pushq	%rbp
	movq	%rdi, %rbx
	movq	8(%rbx), %rdi
	call	sum508
	movl	%eax, %ebp
	movq	16(%rbx), %rdi
	call	sum508
	addl	%eax, %ebp
	addl	(%rbx), %ebp
	movl	cnt508(%rip), %ecx
	leaq	arr508(%rip), %rdx
	movslq	%ecx, %rcx
	movl	%ebp, (%rdx,%rcx,4)
	incl	cnt508(%rip)
	movl	%ebp, %eax
	popq	%rbp
	popq	%rbx
	ret
.L508zero:
	xorl	%eax, %eax
	ret
	.bss
	.align	32
cnt508:
	.zero	4
arr508:
	.zero	40020
res508:
	.zero	40020
	.section	.note.GNU-stack,"",@progbits
