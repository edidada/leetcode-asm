	.text
	.globl	nthMagicalNumber
	.type	nthMagicalNumber, @function
nthMagicalNumber:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	movl	%esi, %r13d
	movl	%edx, %r14d
	movl	%r13d, %eax
	movl	%r14d, %ecx
.L878gcd:
	testl	%ecx, %ecx
	je	.L878gcdd
	xorl	%edx, %edx
	divl	%ecx
	movl	%ecx, %eax
	movl	%edx, %ecx
	jmp	.L878gcd
.L878gcdd:
	movl	%eax, %ecx
	movl	%r13d, %eax
	xorl	%edx, %edx
	divl	%ecx
	imull	%r14d, %eax
	movl	%eax, %r15d
	movl	%r13d, %eax
	cmpl	%r14d, %eax
	jle	.L878mn
	movl	%r14d, %eax
.L878mn:
	movl	%r12d, %ecx
	imulq	%rcx, %rax
	movq	%rax, %rbp
	movl	$1, %ebx
.L878loop:
	cmpq	%rbp, %rbx
	jge	.L878done
	movq	%rbx, %r8
	addq	%rbp, %r8
	shrq	$1, %r8
	movq	%r8, %rax
	xorl	%edx, %edx
	movl	%r13d, %ecx
	divq	%rcx
	movq	%rax, %r9
	movq	%r8, %rax
	xorl	%edx, %edx
	movl	%r14d, %ecx
	divq	%rcx
	addq	%rax, %r9
	movq	%r8, %rax
	xorl	%edx, %edx
	movl	%r15d, %ecx
	divq	%rcx
	subq	%rax, %r9
	movslq	%r12d, %rax
	cmpq	%rax, %r9
	jl	.L878less
	movq	%r8, %rbp
	jmp	.L878loop
.L878less:
	leaq	1(%r8), %rbx
	jmp	.L878loop
.L878done:
	movq	%rbx, %rax
	movl	$1000000007, %ecx
	xorl	%edx, %edx
	divq	%rcx
	movl	%edx, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	nthMagicalNumber, .-nthMagicalNumber
	.section	.note.GNU-stack,"",@progbits