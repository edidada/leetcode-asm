	.text
	.globl	arrayNesting
	.type	arrayNesting, @function
arrayNesting:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	vis565(%rip), %r14
	xorl	%eax, %eax
.L565z:
	cmpl	%r13d, %eax
	jge	.L565zd
	movslq	%eax, %rdx
	movb	$0, (%r14,%rdx)
	incl	%eax
	jmp	.L565z
.L565zd:
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
.L565outer:
	cmpl	%r13d, %ebx
	jge	.L565done
	movslq	%ebx, %rdx
	cmpb	$0, (%r14,%rdx)
	jne	.L565nexti
	xorl	%ebp, %ebp
	movl	%ebx, %eax
.L565walk:
	movslq	%eax, %rdx
	cmpb	$0, (%r14,%rdx)
	jne	.L565walked
	movb	$1, (%r14,%rdx)
	incl	%ebp
	movl	(%r12,%rdx,4), %eax
	jmp	.L565walk
.L565walked:
	cmpl	%r15d, %ebp
	jle	.L565nexti
	movl	%ebp, %r15d
.L565nexti:
	incl	%ebx
	jmp	.L565outer
.L565done:
	movl	%r15d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	arrayNesting, .-arrayNesting
	.bss
	.align	32
vis565:
	.zero	100002
	.section	.note.GNU-stack,"",@progbits