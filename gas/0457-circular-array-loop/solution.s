	.text
	.globl	circularArrayLoop
	.type	circularArrayLoop, @function
circularArrayLoop:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	xorl	%r14d, %r14d
.L457outer:
	cmpl	%r13d, %r14d
	jge	.L457ret0
	movl	%r14d, %ebx
	xorl	%ebp, %ebp
	movslq	%r14d, %rcx
	movl	(%r12,%rcx,4), %r15d
	testl	%r15d, %r15d
	jg	.L457pos
	movl	$-1, %r15d
	jmp	.L457go
.L457pos:
	movl	$1, %r15d
.L457go:
.L457loop:
	movslq	%ebx, %rcx
	movl	(%r12,%rcx,4), %eax
	testl	%eax, %eax
	jg	.L457vpos
	movl	$-1, %edx
	jmp	.L457scmp
.L457vpos:
	movl	$1, %edx
.L457scmp:
	cmpl	%r15d, %edx
	jne	.L457brk
	movl	%ebx, %edx
	addl	%eax, %edx
	movl	%edx, %eax
	cltd
	idivl	%r13d
	testl	%edx, %edx
	jge	.L457nz
	addl	%r13d, %edx
.L457nz:
	cmpl	%ebx, %edx
	je	.L457brk
	movl	%edx, %ebx
	incl	%ebp
	cmpl	%r14d, %ebx
	jne	.L457cont
	cmpl	$1, %ebp
	jle	.L457brk
	movl	$1, %eax
	jmp	.L457ret
.L457cont:
	cmpl	%r13d, %ebp
	jg	.L457brk
	jmp	.L457loop
.L457brk:
	incl	%r14d
	jmp	.L457outer
.L457ret0:
	xorl	%eax, %eax
.L457ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	circularArrayLoop, .-circularArrayLoop
	.section	.note.GNU-stack,"",@progbits
