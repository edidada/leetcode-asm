	.text
	.globl	getMoneyAmount
	.type	getMoneyAmount, @function
getMoneyAmount:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	cmpl	$1, %r12d
	jle	.L375zero
	movl	$2, %r13d
.L375len:
	cmpl	%r12d, %r13d
	jg	.L375done
	movl	$1, %r14d
.L375i:
	movl	%r12d, %eax
	subl	%r13d, %eax
	incl	%eax
	cmpl	%eax, %r14d
	jg	.L375nextlen
	movl	%r14d, %r15d
	addl	%r13d, %r15d
	decl	%r15d
	movl	$0x7fffffff, %r9d
	movl	%r14d, %ebx
.L375k:
	cmpl	%r15d, %ebx
	jg	.L375kdone
	xorl	%r8d, %r8d
	cmpl	%r14d, %ebx
	jle	.L375noL
	movl	%r14d, %eax
	imull	$201, %eax, %eax
	addl	%ebx, %eax
	decl	%eax
	leaq	dp375(%rip), %r10
	movl	(%r10,%rax,4), %r8d
.L375noL:
	cmpl	%r15d, %ebx
	jge	.L375noR
	movl	%ebx, %eax
	incl	%eax
	imull	$201, %eax, %eax
	addl	%r15d, %eax
	leaq	dp375(%rip), %r10
	movl	(%r10,%rax,4), %edx
	cmpl	%r8d, %edx
	jle	.L375noR
	movl	%edx, %r8d
.L375noR:
	addl	%ebx, %r8d
	cmpl	%r9d, %r8d
	jge	.L375knext
	movl	%r8d, %r9d
.L375knext:
	incl	%ebx
	jmp	.L375k
.L375kdone:
	movl	%r14d, %eax
	imull	$201, %eax, %eax
	addl	%r15d, %eax
	leaq	dp375(%rip), %r10
	movl	%r9d, (%r10,%rax,4)
	incl	%r14d
	jmp	.L375i
.L375nextlen:
	incl	%r13d
	jmp	.L375len
.L375done:
	leaq	dp375(%rip), %r10
	movl	$201, %eax
	addl	%r12d, %eax
	movl	(%r10,%rax,4), %eax
	jmp	.L375ret
.L375zero:
	xorl	%eax, %eax
.L375ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	getMoneyAmount, .-getMoneyAmount
	.bss
	.align	32
dp375:
	.zero	201*201*4
	.section	.note.GNU-stack,"",@progbits