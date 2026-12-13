# LeetCode 443. String Compression
# int compress(char *chars, int charsSize)

	.text
	.globl	compress
	.type	compress, @function
compress:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15

	movq	%rdi, %r12
	movl	%esi, %r13d

	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
.L443rd:
	cmpl	%r13d, %ebx
	jge	.L443done
	movsbl	(%r12,%rbx), %r14d
	movl	%ebx, %r15d
.L443sc:
	cmpl	%r13d, %r15d
	jge	.L443scd
	movsbl	(%r12,%r15), %eax
	cmpl	%r14d, %eax
	jne	.L443scd
	incl	%r15d
	jmp	.L443sc
.L443scd:
	movslq	%ebp, %rax
	movb	%r14b, (%r12,%rax)
	incl	%ebp
	movl	%r15d, %eax
	subl	%ebx, %eax
	cmpl	$1, %eax
	jle	.L443ad
	leaq	dig443(%rip), %rdi
	xorl	%ecx, %ecx
.L443td:
	xorl	%edx, %edx
	movl	$10, %r8d
	divl	%r8d
	addb	$48, %dl
	movb	%dl, (%rdi,%rcx)
	incl	%ecx
	testl	%eax, %eax
	jnz	.L443td
	decl	%ecx
.L443o:
	cmpl	$0, %ecx
	jl	.L443ad
	movsbl	(%rdi,%rcx), %eax
	movslq	%ebp, %rdx
	movb	%al, (%r12,%rdx)
	incl	%ebp
	decl	%ecx
	jmp	.L443o
.L443ad:
	movl	%r15d, %ebx
	jmp	.L443rd
.L443done:
	movl	%ebp, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	compress, .-compress

	.bss
	.align	1
dig443:
	.zero	16