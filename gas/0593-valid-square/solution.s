# 593. Valid Square
# bool validSquare(int *p1, int p1Size, int *p2, int p2Size,
#                  int *p3, int p3Size, int *p4, int p4Size)
# 六条边平方距离排序，四条相等、两条相等且为两倍。
	.text
	.globl	validSquare
.L593_d:
	movl	(%rdi), %eax
	subl	(%rsi), %eax
	movslq	%eax, %r8
	imulq	%r8, %r8
	movl	4(%rdi), %eax
	subl	4(%rsi), %eax
	movslq	%eax, %r9
	imulq	%r9, %r9
	addq	%r9, %r8
	movq	%r8, (%rdx)
	ret
validSquare:
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$64, %rsp
	movq	%rdi, %r12
	movq	%rdx, %r13
	movq	%r8, %r14
	movq	104(%rsp), %r15
	movq	%r12, %rdi
	movq	%r13, %rsi
	leaq	(%rsp), %rdx
	call	.L593_d
	movq	%r12, %rdi
	movq	%r14, %rsi
	leaq	8(%rsp), %rdx
	call	.L593_d
	movq	%r12, %rdi
	movq	%r15, %rsi
	leaq	16(%rsp), %rdx
	call	.L593_d
	movq	%r13, %rdi
	movq	%r14, %rsi
	leaq	24(%rsp), %rdx
	call	.L593_d
	movq	%r13, %rdi
	movq	%r15, %rsi
	leaq	32(%rsp), %rdx
	call	.L593_d
	movq	%r14, %rdi
	movq	%r15, %rsi
	leaq	40(%rsp), %rdx
	call	.L593_d
	movl	$1, %ecx
.L593_so:
	cmpl	$6, %ecx
	jge	.L593_sod
	movq	(%rsp,%rcx,8), %r8
	movl	%ecx, %edx
.L593_si:
	testl	%edx, %edx
	je	.L593_sd2
	movq	-8(%rsp,%rdx,8), %rax
	cmpq	%r8, %rax
	jbe	.L593_sd2
	movq	%rax, (%rsp,%rdx,8)
	decl	%edx
	jmp	.L593_si
.L593_sd2:
	movq	%r8, (%rsp,%rdx,8)
	incl	%ecx
	jmp	.L593_so
.L593_sod:
	movq	(%rsp), %rax
	testq	%rax, %rax
	je	.L593_no
	cmpq	%rax, 8(%rsp)
	jne	.L593_no
	cmpq	%rax, 16(%rsp)
	jne	.L593_no
	cmpq	%rax, 24(%rsp)
	jne	.L593_no
	movq	32(%rsp), %rdx
	cmpq	%rdx, 40(%rsp)
	jne	.L593_no
	addq	%rax, %rax
	cmpq	%rax, %rdx
	jne	.L593_no
	movl	$1, %eax
	jmp	.L593_out
.L593_no:
	xorl	%eax, %eax
.L593_out:
	addq	$64, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	ret
	.section .note.GNU-stack,"",@progbits