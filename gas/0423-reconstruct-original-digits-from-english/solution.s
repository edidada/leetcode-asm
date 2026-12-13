	.text
	.globl	originalDigits
	.type	originalDigits, @function
originalDigits:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	leaq	cnt423(%rip), %r13
	xorl	%ecx, %ecx
.L423z:
	movl	$0, (%r13,%rcx,4)
	incl	%ecx
	cmpl	$26, %ecx
	jl	.L423z
	xorl	%ebx, %ebx
.L423c:
	movzbl	(%r12,%rbx), %eax
	testb	%al, %al
	je	.L423cd
	subl	$97, %eax
	incl	(%r13,%rax,4)
	incl	%ebx
	jmp	.L423c
.L423cd:
	leaq	dig423(%rip), %r14
	movl	100(%r13), %eax
	movl	%eax, (%r14)
	movl	88(%r13), %eax
	movl	%eax, 8(%r14)
	movl	80(%r13), %eax
	movl	%eax, 16(%r14)
	movl	92(%r13), %eax
	movl	%eax, 24(%r14)
	movl	24(%r13), %eax
	movl	%eax, 32(%r14)
	movl	56(%r13), %eax
	subl	(%r14), %eax
	subl	8(%r14), %eax
	subl	16(%r14), %eax
	movl	%eax, 4(%r14)
	movl	28(%r13), %eax
	subl	32(%r14), %eax
	movl	%eax, 12(%r14)
	movl	20(%r13), %eax
	subl	16(%r14), %eax
	movl	%eax, 20(%r14)
	movl	72(%r13), %eax
	subl	24(%r14), %eax
	movl	%eax, 28(%r14)
	movl	32(%r13), %eax
	subl	20(%r14), %eax
	subl	24(%r14), %eax
	subl	32(%r14), %eax
	movl	%eax, 36(%r14)
	leaq	out423(%rip), %r15
	xorl	%r12d, %r12d
.L423d:
	cmpl	$10, %r12d
	jge	.L423dd
	movl	(%r14,%r12,4), %ecx
	testl	%ecx, %ecx
	jle	.L423dnext
	movb	%r12b, %dl
	addb	$48, %dl
.L423rep:
	movb	%dl, (%r15)
	incq	%r15
	decl	%ecx
	jnz	.L423rep
.L423dnext:
	incl	%r12d
	jmp	.L423d
.L423dd:
	movb	$0, (%r15)
	leaq	out423(%rip), %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	originalDigits, .-originalDigits
	.bss
	.align	32
cnt423:
	.zero	104
dig423:
	.zero	40
out423:
	.zero	256
	.section	.note.GNU-stack,"",@progbits