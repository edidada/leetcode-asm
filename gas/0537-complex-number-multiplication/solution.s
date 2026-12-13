	.text
	.globl	complexNumberMultiply
	.type	complexNumberMultiply, @function
complexNumberMultiply:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movq	%rsi, %r13
	movq	%r12, %rdi
	call	parse537
	movl	%eax, %r14d
	incq	%rdi
	call	parse537
	movl	%eax, %r15d
	movq	%r13, %rdi
	call	parse537
	movl	%eax, %ebx
	incq	%rdi
	call	parse537
	movl	%eax, %ebp
	movl	%r14d, %r8d
	imull	%ebx, %r8d
	movl	%r15d, %eax
	imull	%ebp, %eax
	subl	%eax, %r8d
	movl	%r14d, %r9d
	imull	%ebp, %r9d
	movl	%r15d, %eax
	imull	%ebx, %eax
	addl	%eax, %r9d
	leaq	buf537(%rip), %r10
	movq	%r10, %r11
	movl	%r8d, %eax
	movq	%r11, %rdi
	call	itoa537
	movq	%rdi, %r11
	movb	$43, (%r11)
	incq	%r11
	movl	%r9d, %eax
	movq	%r11, %rdi
	call	itoa537
	movq	%rdi, %r11
	movb	$105, (%r11)
	incq	%r11
	movb	$0, (%r11)
	movq	%r10, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	complexNumberMultiply, .-complexNumberMultiply

	.type	parse537, @function
parse537:
	xorl	%eax, %eax
	movl	$1, %ecx
	cmpb	$45, (%rdi)
	jne	.L537digits
	movl	$-1, %ecx
	incq	%rdi
.L537digits:
	movzbl	(%rdi), %edx
	cmpb	$48, %dl
	jb	.L537done
	cmpb	$57, %dl
	ja	.L537done
	imull	$10, %eax, %eax
	subl	$48, %edx
	addl	%edx, %eax
	incq	%rdi
	jmp	.L537digits
.L537done:
	imull	%ecx, %eax
	ret
	.size	parse537, .-parse537

	.type	itoa537, @function
itoa537:
	testl	%eax, %eax
	jge	.L537pos
	movb	$45, (%rdi)
	incq	%rdi
	negl	%eax
.L537pos:
	leaq	tmp537+16(%rip), %rsi
	movb	$0, (%rsi)
	movl	$10, %ecx
.L537conv:
	xorl	%edx, %edx
	divl	%ecx
	addb	$48, %dl
	decq	%rsi
	movb	%dl, (%rsi)
	testl	%eax, %eax
	jnz	.L537conv
.L537copy:
	movb	(%rsi), %al
	testb	%al, %al
	jz	.L537cd
	movb	%al, (%rdi)
	incq	%rdi
	incq	%rsi
	jmp	.L537copy
.L537cd:
	ret
	.size	itoa537, .-itoa537
	.bss
	.align	32
buf537:
	.zero	128
tmp537:
	.zero	32
	.section	.note.GNU-stack,"",@progbits