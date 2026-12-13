	.text
	.globl	magicalString
	.type	magicalString, @function
magicalString:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	cmpl	$1, %r12d
	jle	.L481one
	leaq	s481(%rip), %r13
	movb	$1, (%r13)
	movl	$1, %r14d
	xorl	%r15d, %r15d
	movl	$2, %ebp
.L481build:
	cmpl	%r12d, %r14d
	jge	.L481count
	movzbl	(%r13,%r15), %ecx
	incl	%r15d
.L481fill:
	testl	%ecx, %ecx
	jz	.L481filled
	cmpl	%r12d, %r14d
	jge	.L481filled
	movslq	%r14d, %rax
	movb	%bpl, (%r13,%rax)
	incl	%r14d
	decl	%ecx
	jmp	.L481fill
.L481filled:
	cmpl	$1, %ebp
	je	.L481set2
	movl	$1, %ebp
	jmp	.L481build
.L481set2:
	movl	$2, %ebp
	jmp	.L481build
.L481count:
	xorl	%eax, %eax
	xorl	%ebx, %ebx
.L481cnt:
	cmpl	%r12d, %ebx
	jge	.L481ret
	movslq	%ebx, %rdx
	cmpb	$1, (%r13,%rdx)
	jne	.L481cnext
	incl	%eax
.L481cnext:
	incl	%ebx
	jmp	.L481cnt
.L481one:
	movl	$1, %eax
.L481ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	magicalString, .-magicalString
	.bss
	.align	32
s481:
	.zero	100002
	.section	.note.GNU-stack,"",@progbits