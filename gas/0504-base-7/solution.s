# LeetCode 504. Base 7
# char *convertToBase7(int num)

	.text
	.globl	convertToBase7
	.type	convertToBase7, @function
convertToBase7:
	pushq	%rbx
	movslq	%edi, %rax
	xorl	%r8d, %r8d
	testq	%rax, %rax
	jns	.L504pos
	negq	%rax
	movl	$1, %r8d
.L504pos:
	leaq	buf504+15(%rip), %rbx
	movb	$0, (%rbx)
	movq	$7, %rcx
	testq	%rax, %rax
	jnz	.L504gen
	decq	%rbx
	movb	$48, (%rbx)
	jmp	.L504sign
.L504gen:
	decq	%rbx
	xorl	%edx, %edx
	divq	%rcx
	addb	$48, %dl
	movb	%dl, (%rbx)
	testq	%rax, %rax
	jnz	.L504gen
.L504sign:
	testl	%r8d, %r8d
	jz	.L504ret
	decq	%rbx
	movb	$45, (%rbx)
.L504ret:
	movq	%rbx, %rax
	popq	%rbx
	ret
	.size	convertToBase7, .-convertToBase7

	.data
buf504:
	.zero	16