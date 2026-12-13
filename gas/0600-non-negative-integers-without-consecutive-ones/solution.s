	.text
	.globl	findIntegers
	.type	findIntegers, @function
findIntegers:
	leaq	f600(%rip), %r8
	movl	$1, (%r8)
	movl	$2, 4(%r8)
	movl	$2, %ecx
.L600f:
	cmpl	$32, %ecx
	jge	.L600fd
	movl	-4(%r8,%rcx,4), %eax
	addl	-8(%r8,%rcx,4), %eax
	movl	%eax, (%r8,%rcx,4)
	incl	%ecx
	jmp	.L600f
.L600fd:
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	movl	$30, %ecx
.L600loop:
	testl	%ecx, %ecx
	js	.L600ld
	movl	%edi, %edx
	shrl	%cl, %edx
	andl	$1, %edx
	testl	%edx, %edx
	je	.L600zero
	movslq	%ecx, %r10
	addl	(%r8,%r10,4), %eax
	testl	%r9d, %r9d
	jne	.L600ret
	movl	$1, %r9d
	jmp	.L600next
.L600zero:
	xorl	%r9d, %r9d
.L600next:
	decl	%ecx
	jmp	.L600loop
.L600ld:
	incl	%eax
.L600ret:
	ret
	.size	findIntegers, .-findIntegers
	.bss
	.align	32
f600:
	.zero	128
	.section	.note.GNU-stack,"",@progbits
