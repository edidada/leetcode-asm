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
	cmpl	$3, %r12d
	jg	.L481build
	movl	$1, %eax
	jmp	.L481ret
.L481build:
	leaq	s481(%rip), %r13
	movb	$1, (%r13)
	movb	$2, 1(%r13)
	movb	$2, 2(%r13)
	movl	$2, %r14d
	movl	$3, %r15d
	movl	$1, %ebx
.L481loop:
	cmpl	%r12d, %r15d
	jge	.L481done
	movslq	%r15d, %rax
	movzbl	-1(%r13,%rax), %r8d
	movl	$3, %r9d
	subl	%r8d, %r9d
	movslq	%r14d, %rax
	movzbl	(%r13,%rax), %ecx
.L481fill:
	cmpl	%r12d, %r15d
	jge	.L481filled
	testl	%ecx, %ecx
	jz	.L481filled
	movslq	%r15d, %rax
	movb	%r9b, (%r13,%rax)
	cmpl	$1, %r9d
	jne	.L481noadd
	incl	%ebx
.L481noadd:
	incl	%r15d
	decl	%ecx
	jmp	.L481fill
.L481filled:
	incl	%r14d
	jmp	.L481loop
.L481done:
	movl	%ebx, %eax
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