# LeetCode 541. Reverse String II
# char *reverseStr(char *s, int k)

	.text
	.globl	reverseStr
	.type	reverseStr, @function
reverseStr:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d
	xorl	%r14d, %r14d
.L541slen:
	cmpb	$0, (%r12,%r14)
	je	.L541slend
	incl	%r14d
	jmp	.L541slen
.L541slend:
	xorl	%ebp, %ebp
.L541block:
	cmpl	%r14d, %ebp
	jge	.L541done
	movl	%ebp, %r8d
	leal	-1(%rbp,%r13), %r9d
	cmpl	%r14d, %r9d
	jl	.L541rok
	movl	%r14d, %r9d
	decl	%r9d
.L541rok:
.L541swap:
	cmpl	%r9d, %r8d
	jge	.L541swd
	movslq	%r8d, %rax
	movslq	%r9d, %rcx
	movb	(%r12,%rax), %dl
	movb	(%r12,%rcx), %r10b
	movb	%r10b, (%r12,%rax)
	movb	%dl, (%r12,%rcx)
	incl	%r8d
	decl	%r9d
	jmp	.L541swap
.L541swd:
	movl	%r13d, %eax
	addl	%eax, %eax
	addl	%eax, %ebp
	jmp	.L541block
.L541done:
	movq	%r12, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	reverseStr, .-reverseStr