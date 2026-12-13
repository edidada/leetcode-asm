# LeetCode 640. 求解方程
# char *solveEquation(char *equation)

	.text
	.globl	solveEquation
solveEquation:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r14
	xorq	%r12, %r12
	xorq	%r13, %r13
	movl	$1, %r15d
.L640_loop:
	movzbl	(%r14), %eax
	testb	%al, %al
	je	.L640_solve
	cmpb	$61, %al
	jne	.L640_term
	movl	$-1, %r15d
	incq	%r14
	jmp	.L640_loop
.L640_term:
	movl	$1, %ebx
	cmpb	$43, %al
	jne	.L640_chkminus
	incq	%r14
	jmp	.L640_num
.L640_chkminus:
	cmpb	$45, %al
	jne	.L640_num
	movl	$-1, %ebx
	incq	%r14
.L640_num:
	xorl	%ebp, %ebp
	xorl	%r8d, %r8d
.L640_dig:
	movzbl	(%r14), %eax
	subl	$48, %eax
	cmpl	$9, %eax
	ja	.L640_dige
	imull	$10, %ebp, %ebp
	addl	%eax, %ebp
	incq	%r14
	movl	$1, %r8d
	jmp	.L640_dig
.L640_dige:
	testl	%r8d, %r8d
	jne	.L640_have
	movl	$1, %ebp
.L640_have:
	imull	%ebx, %ebp
	imull	%r15d, %ebp
	cmpb	$120, (%r14)
	jne	.L640_const
	movslq	%ebp, %rax
	addq	%rax, %r12
	incq	%r14
	jmp	.L640_loop
.L640_const:
	movslq	%ebp, %rax
	addq	%rax, %r13
	jmp	.L640_loop
.L640_solve:
	testq	%r12, %r12
	jne	.L640_one
	testq	%r13, %r13
	jne	.L640_nosol
	leaq	msg_inf640(%rip), %rax
	jmp	.L640_ret
.L640_nosol:
	leaq	msg_no640(%rip), %rax
	jmp	.L640_ret
.L640_one:
	movl	$32, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movq	%r13, %rax
	negq	%rax
	cqto
	idivq	%r12
	movq	%rbx, %rdi
	leaq	fmt_eq640(%rip), %rsi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	sprintf@PLT
	movq	%rbx, %rax
.L640_ret:
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

	.section .rodata
fmt_eq640:	.asciz	"x=%d"
msg_inf640:	.asciz	"Infinite solutions"
msg_no640:	.asciz	"No solution"
	.section .note.GNU-stack,"",@progbits