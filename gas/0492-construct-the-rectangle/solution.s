# LeetCode 492. Construct the Rectangle
# int *constructRectangle(int area, int *returnSize)

	.text
	.globl	constructRectangle
	.type	constructRectangle, @function
constructRectangle:
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$8, %rsp

	movl	%edi, %r12d
	movq	%rsi, %r13
	movl	$1, %ebx
.L492sq:
	leaq	1(%rbx), %rax
	imulq	%rax, %rax
	movslq	%r12d, %rdx
	cmpq	%rdx, %rax
	jg	.L492chk
	incq	%rbx
	jmp	.L492sq
.L492chk:
	movl	%r12d, %eax
	xorl	%edx, %edx
	divl	%ebx
	testl	%edx, %edx
	jz	.L492ok
	decq	%rbx
	jmp	.L492chk
.L492ok:
	movl	$8, %edi
	call	malloc@PLT
	movq	%rax, %r14
	movl	%r12d, %eax
	xorl	%edx, %edx
	divl	%ebx
	movl	%eax, (%r14)
	movl	%ebx, 4(%r14)
	movl	$2, (%r13)
	movq	%r14, %rax
	addq	$8, %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
	.size	constructRectangle, .-constructRectangle