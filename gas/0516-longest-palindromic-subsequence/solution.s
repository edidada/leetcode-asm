# LeetCode 516. Longest Palindromic Subsequence
# int longestPalindromeSubseq(char *s)

	.text
	.globl	longestPalindromeSubseq
	.type	longestPalindromeSubseq, @function
longestPalindromeSubseq:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	xorl	%r13d, %r13d
.L516slen:
	cmpb	$0, (%r12,%r13)
	je	.L516slend
	incl	%r13d
	jmp	.L516slen
.L516slend:
	testl	%r13d, %r13d
	jz	.L516zero
	leaq	prev516(%rip), %r14
	leaq	cur516(%rip), %r15
	xorl	%ecx, %ecx
.L516z:
	cmpl	%r13d, %ecx
	jge	.L516zd
	movslq	%ecx, %rax
	movl	$0, (%r14,%rax,4)
	movl	$0, (%r15,%rax,4)
	incl	%ecx
	jmp	.L516z
.L516zd:
	movl	%r13d, %ebx
	decl	%ebx
.L516outer:
	testl	%ebx, %ebx
	js	.L516done
	movslq	%ebx, %rax
	movl	$1, (%r15,%rax,4)
	leal	1(%rbx), %ebp
.L516inner:
	cmpl	%r13d, %ebp
	jge	.L516innerd
	movslq	%ebx, %rax
	movsbl	(%r12,%rax), %edx
	movslq	%ebp, %rax
	movsbl	(%r12,%rax), %ecx
	cmpl	%ecx, %edx
	jne	.L516neq
	movl	$2, %r8d
	leal	-1(%rbp), %eax
	cmpl	%ebx, %eax
	jle	.L516setv
	movslq	%eax, %rax
	addl	(%r14,%rax,4), %r8d
	jmp	.L516setv
.L516neq:
	movslq	%ebp, %rax
	movl	(%r14,%rax,4), %r8d
	leal	-1(%rbp), %eax
	movslq	%eax, %rax
	movl	(%r15,%rax,4), %ecx
	cmpl	%r8d, %ecx
	jle	.L516setv
	movl	%ecx, %r8d
.L516setv:
	movslq	%ebp, %rax
	movl	%r8d, (%r15,%rax,4)
	incl	%ebp
	jmp	.L516inner
.L516innerd:
	movl	%ebx, %ecx
.L516copy:
	cmpl	%r13d, %ecx
	jge	.L516copyd
	movslq	%ecx, %rax
	movl	(%r15,%rax,4), %edx
	movl	%edx, (%r14,%rax,4)
	incl	%ecx
	jmp	.L516copy
.L516copyd:
	decl	%ebx
	jmp	.L516outer
.L516done:
	movl	%r13d, %ecx
	decl	%ecx
	movslq	%ecx, %rcx
	movl	(%r14,%rcx,4), %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
.L516zero:
	xorl	%eax, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	longestPalindromeSubseq, .-longestPalindromeSubseq

	.bss
	.align	4
prev516:
	.zero	4004
cur516:
	.zero	4004