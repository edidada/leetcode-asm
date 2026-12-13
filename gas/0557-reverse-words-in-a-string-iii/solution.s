# LeetCode 557. Reverse Words in a String III
# char *reverseWords557(char *s)

	.text
rev557:
	cmpl	%edx, %esi
	jge	.L557rret
.L557rloop:
	movslq	%esi, %rax
	movslq	%edx, %rcx
	movb	(%rdi,%rax), %r8b
	movb	(%rdi,%rcx), %r9b
	movb	%r9b, (%rdi,%rax)
	movb	%r8b, (%rdi,%rcx)
	incl	%esi
	decl	%edx
	cmpl	%edx, %esi
	jl	.L557rloop
.L557rret:
	ret

	.globl	reverseWords557
	.type	reverseWords557, @function
reverseWords557:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	xorl	%r13d, %r13d
.L557slen:
	cmpb	$0, (%r12,%r13)
	je	.L557slend
	incl	%r13d
	jmp	.L557slen
.L557slend:
	movq	%r12, %rdi
	xorl	%esi, %esi
	movl	%r13d, %edx
	decl	%edx
	call	rev557

	xorl	%ebp, %ebp
.L557outer:
	cmpl	%r13d, %ebp
	jge	.L557done
.L557skip:
	cmpl	%r13d, %ebp
	jge	.L557done
	movslq	%ebp, %rax
	cmpb	$32, (%r12,%rax)
	jne	.L557word
	incl	%ebp
	jmp	.L557skip
.L557word:
	movl	%ebp, %r14d
.L557wloop:
	cmpl	%r13d, %ebp
	jge	.L557wend
	movslq	%ebp, %rax
	cmpb	$32, (%r12,%rax)
	je	.L557wend
	incl	%ebp
	jmp	.L557wloop
.L557wend:
	movq	%r12, %rdi
	movl	%r14d, %esi
	movl	%ebp, %edx
	decl	%edx
	call	rev557
	jmp	.L557outer
.L557done:
	movq	%r12, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	reverseWords557, .-reverseWords557