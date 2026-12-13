# LeetCode 592. 分数加减运算
# char *fractionAddition(char *expression)

	.text
	.globl	fractionAddition
fractionAddition:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rdi, %r14
	xorq	%r12, %r12
	movq	$1, %r13
.L592_loop:
	movzbl	(%r14), %eax
	testb	%al, %al
	je	.L592_done
	movl	$1, %r15d
	cmpb	$45, %al
	jne	.L592_plus
	movl	$-1, %r15d
	incq	%r14
	jmp	.L592_num
.L592_plus:
	cmpb	$43, %al
	jne	.L592_num
	incq	%r14
.L592_num:
	xorl	%ebx, %ebx
.L592_n1:
	movzbl	(%r14), %eax
	subl	$48, %eax
	cmpl	$9, %eax
	ja	.L592_n1e
	imull	$10, %ebx, %ebx
	addl	%eax, %ebx
	incq	%r14
	jmp	.L592_n1
.L592_n1e:
	incq	%r14
	xorl	%ebp, %ebp
.L592_d1:
	movzbl	(%r14), %eax
	subl	$48, %eax
	cmpl	$9, %eax
	ja	.L592_d1e
	imull	$10, %ebp, %ebp
	addl	%eax, %ebp
	incq	%r14
	jmp	.L592_d1
.L592_d1e:
	movq	%r12, %rax
	imulq	%rbp, %rax
	movslq	%r15d, %rcx
	imulq	%rbx, %rcx
	imulq	%r13, %rcx
	addq	%rcx, %rax
	movq	%rax, %r12
	movq	%r13, %rax
	imulq	%rbp, %rax
	movq	%rax, %r13
	movq	%r12, %rdi
	movq	%r13, %rsi
	call	gcd592
	movq	%rax, %rcx
	movq	%r12, %rax
	cqto
	idivq	%rcx
	movq	%rax, %r12
	movq	%r13, %rax
	cqto
	idivq	%rcx
	movq	%rax, %r13
	jmp	.L592_loop
.L592_done:
	testq	%r13, %r13
	jns	.L592_pos
	negq	%r13
	negq	%r12
.L592_pos:
	movl	$32, %edi
	call	malloc@PLT
	movq	%rax, %rbx
	movq	%rbx, %rdi
	testq	%r12, %r12
	je	.L592_zero
	cmpq	$1, %r13
	jne	.L592_two
	leaq	fmt_n592(%rip), %rsi
	movq	%r12, %rdx
	xorl	%eax, %eax
	call	sprintf@PLT
	jmp	.L592_out
.L592_zero:
	xorl	%edx, %edx
	movl	$1, %ecx
	leaq	fmt_nd592(%rip), %rsi
	xorl	%eax, %eax
	call	sprintf@PLT
	jmp	.L592_out
.L592_two:
	leaq	fmt_nd592(%rip), %rsi
	movq	%r12, %rdx
	movq	%r13, %rcx
	xorl	%eax, %eax
	call	sprintf@PLT
.L592_out:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret

gcd592:
	movq	%rdi, %rax
	testq	%rax, %rax
	jns	.Lg592_a
	negq	%rax
.Lg592_a:
	movq	%rsi, %rdx
	testq	%rdx, %rdx
	jns	.Lg592_b
	negq	%rdx
.Lg592_b:
	movq	%rax, %r8
	movq	%rdx, %r9
.Lg592_l:
	testq	%r9, %r9
	je	.Lg592_d
	movq	%r8, %rax
	xorl	%edx, %edx
	divq	%r9
	movq	%r9, %r8
	movq	%rdx, %r9
	jmp	.Lg592_l
.Lg592_d:
	movq	%r8, %rax
	ret

	.section .rodata
fmt_nd592:	.asciz	"%ld/%ld"
fmt_n592:	.asciz	"%ld"
	.section .note.GNU-stack,"",@progbits