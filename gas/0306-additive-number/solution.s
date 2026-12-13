# 306. Additive Number
# bool isAdditiveNumber(char *num)
	.bss
buf306:	.space 64
	.text
	.globl	isAdditiveNumber
.L306_add:                       # rdi=a, esi=alen, rdx=b, ecx=blen, r8=out -> eax=len
	movl	%esi, %r9d
	movq	%rdx, %rsi
	movl	%ecx, %r10d
	xorl	%r11d, %r11d
	xorl	%eax, %eax
.L306_al:
	xorl	%edx, %edx
	cmpl	%r9d, %eax
	jge	.L306_anb
	movl	%r9d, %ecx
	subl	$1, %ecx
	subl	%eax, %ecx
	movzbl	(%rdi,%rcx), %edx
	subl	$48, %edx
.L306_anb:
	cmpl	%r10d, %eax
	jge	.L306_anc
	movl	%r10d, %ecx
	subl	$1, %ecx
	subl	%eax, %ecx
	movzbl	(%rsi,%rcx), %ecx
	subl	$48, %ecx
	addl	%ecx, %edx
.L306_anc:
	addl	%r11d, %edx
	xorl	%r11d, %r11d
	cmpl	$10, %edx
	jl	.L306_ns
	subl	$10, %edx
	movl	$1, %r11d
.L306_ns:
	addl	$48, %edx
	movb	%dl, (%r8,%rax)
	incl	%eax
	cmpl	%r9d, %eax
	jl	.L306_al
	cmpl	%r10d, %eax
	jl	.L306_al
	testl	%r11d, %r11d
	jne	.L306_al
	ret
isAdditiveNumber:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$72, %rsp
	movq	%rdi, %r12
	xorl	%eax, %eax
.L306_sl:
	cmpb	$0, (%r12,%rax)
	je	.L306_sd
	incl	%eax
	jmp	.L306_sl
.L306_sd:
	movl	%eax, %r13d
	movl	$1, %r14d
.L306_l1:
	movl	%r13d, %eax
	subl	$2, %eax
	cmpl	%eax, %r14d
	jg	.L306_no
	cmpb	$48, (%r12)
	jne	.L306_l1ok
	cmpl	$1, %r14d
	jg	.L306_n1
.L306_l1ok:
	movl	$1, %r15d
.L306_l2:
	movl	%r13d, %eax
	subl	%r14d, %eax
	decl	%eax
	cmpl	%eax, %r15d
	jg	.L306_n1
	movl	%r14d, %eax
	cmpb	$48, (%r12,%rax)
	jne	.L306_l2ok
	cmpl	$1, %r15d
	jg	.L306_n2
.L306_l2ok:
	movl	$0, (%rsp)
	movl	%r14d, 8(%rsp)
	movl	%r14d, 16(%rsp)
	movl	%r15d, 24(%rsp)
	leal	(%r14,%r15), %eax
	movl	%eax, 32(%rsp)
	cmpl	%r13d, %eax
	jge	.L306_n2
.L306_chain:
	movl	32(%rsp), %eax
	cmpl	%r13d, %eax
	jge	.L306_ok
	movq	%r12, %rdi
	movl	(%rsp), %eax
	addq	%rax, %rdi
	movl	8(%rsp), %esi
	movq	%r12, %rdx
	movl	16(%rsp), %eax
	addq	%rax, %rdx
	movl	24(%rsp), %ecx
	leaq	buf306(%rip), %r8
	call	.L306_add
	movl	%eax, 40(%rsp)
	movl	32(%rsp), %ecx
	addl	%eax, %ecx
	cmpl	%r13d, %ecx
	jg	.L306_n2
	xorl	%r9d, %r9d
.L306_cmp:
	cmpl	40(%rsp), %r9d
	jge	.L306_cmpeq
	movl	40(%rsp), %ecx
	subl	$1, %ecx
	subl	%r9d, %ecx
	leaq	buf306(%rip), %rax
	movb	(%rax,%rcx), %al
	movl	32(%rsp), %ecx
	addl	%r9d, %ecx
	cmpb	(%r12,%rcx), %al
	jne	.L306_n2
	incl	%r9d
	jmp	.L306_cmp
.L306_cmpeq:
	movl	16(%rsp), %eax
	movl	%eax, (%rsp)
	movl	24(%rsp), %eax
	movl	%eax, 8(%rsp)
	movl	32(%rsp), %eax
	movl	%eax, 16(%rsp)
	movl	40(%rsp), %eax
	movl	%eax, 24(%rsp)
	movl	32(%rsp), %eax
	addl	40(%rsp), %eax
	movl	%eax, 32(%rsp)
	cmpl	%r13d, %eax
	jl	.L306_chain
.L306_ok:
	movl	$1, %eax
	jmp	.L306_out
.L306_n2:
	incl	%r15d
	jmp	.L306_l2
.L306_n1:
	incl	%r14d
	jmp	.L306_l1
.L306_no:
	xorl	%eax, %eax
.L306_out:
	addq	$72, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.section .note.GNU-stack,"",@progbits