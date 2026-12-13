	.text
	.globl	readBinaryWatch
	.type	readBinaryWatch, @function
readBinaryWatch:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rsi, %r15
	movl	%edi, %r14d
	leaq	arr401(%rip), %r13
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
.L401h:
	cmpl	$12, %ebx
	jge	.L401hdone
	movl	%ebx, %eax
	xorl	%r8d, %r8d
.L401hpc:
	testl	%eax, %eax
	je	.L401hpcd
	movl	%eax, %edx
	andl	$1, %edx
	addl	%edx, %r8d
	shrl	$1, %eax
	jmp	.L401hpc
.L401hpcd:
	xorl	%ebp, %ebp
.L401m:
	cmpl	$60, %ebp
	jge	.L401mdone
	movl	%ebp, %eax
	xorl	%r9d, %r9d
.L401mpc:
	testl	%eax, %eax
	je	.L401mpcd
	movl	%eax, %edx
	andl	$1, %edx
	addl	%edx, %r9d
	shrl	$1, %eax
	jmp	.L401mpc
.L401mpcd:
	movl	%r8d, %eax
	addl	%r9d, %eax
	cmpl	%r14d, %eax
	jne	.L401mnext
	movq	%r12, %rax
	shlq	$3, %rax
	leaq	buf401(%rip), %r11
	addq	%rax, %r11
	movq	%r11, %r10
	movl	%ebx, %eax
	xorl	%edx, %edx
	movl	$10, %esi
	divl	%esi
	testl	%eax, %eax
	je	.L401h1
	addb	$48, %al
	movb	%al, (%r10)
	incq	%r10
.L401h1:
	movb	%dl, %al
	addb	$48, %al
	movb	%al, (%r10)
	incq	%r10
	movb	$58, (%r10)
	incq	%r10
	movl	%ebp, %eax
	xorl	%edx, %edx
	movl	$10, %esi
	divl	%esi
	addb	$48, %al
	movb	%al, (%r10)
	incq	%r10
	movb	%dl, %al
	addb	$48, %al
	movb	%al, (%r10)
	incq	%r10
	movb	$0, (%r10)
	movq	%r11, (%r13,%r12,8)
	incl	%r12d
.L401mnext:
	incl	%ebp
	jmp	.L401m
.L401mdone:
	incl	%ebx
	jmp	.L401h
.L401hdone:
	movl	%r12d, (%r15)
	movq	%r13, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	readBinaryWatch, .-readBinaryWatch
	.bss
	.align	32
buf401:
	.zero	128
arr401:
	.zero	128
	.section	.note.GNU-stack,"",@progbits