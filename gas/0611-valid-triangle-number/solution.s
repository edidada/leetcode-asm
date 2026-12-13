	.text
	.globl	triangleNumber
	.type	triangleNumber, @function
triangleNumber:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	cmpl	$3, %r13d
	jl	.L611zero
	movl	$1, %ebx
.L611sort:
	cmpl	%r13d, %ebx
	jge	.L611sorted
	movl	(%r12,%rbx,4), %r14d
	movl	%ebx, %r15d
	decl	%r15d
.L611sinner:
	testl	%r15d, %r15d
	js	.L611splace
	movslq	%r15d, %rax
	movl	(%r12,%rax,4), %eax
	cmpl	%r14d, %eax
	jle	.L611splace
	movslq	%r15d, %rdx
	movl	%eax, 4(%r12,%rdx,4)
	decl	%r15d
	jmp	.L611sinner
.L611splace:
	incl	%r15d
	movslq	%r15d, %rdx
	movl	%r14d, (%r12,%rdx,4)
	incl	%ebx
	jmp	.L611sort
.L611sorted:
	xorl	%eax, %eax
	movl	%r13d, %ebx
	decl	%ebx
.L611kloop:
	cmpl	$2, %ebx
	jl	.L611done
	xorl	%r14d, %r14d
	movl	%ebx, %r15d
	decl	%r15d
.L611pair:
	cmpl	%r15d, %r14d
	jge	.L611knext
	movslq	%r14d, %rdx
	movl	(%r12,%rdx,4), %ecx
	movslq	%r15d, %rdx
	addl	(%r12,%rdx,4), %ecx
	movslq	%ebx, %rdx
	cmpl	(%r12,%rdx,4), %ecx
	jle	.L611iup
	movl	%r15d, %ecx
	subl	%r14d, %ecx
	addl	%ecx, %eax
	decl	%r15d
	jmp	.L611pair
.L611iup:
	incl	%r14d
	jmp	.L611pair
.L611knext:
	decl	%ebx
	jmp	.L611kloop
.L611zero:
	xorl	%eax, %eax
.L611done:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	triangleNumber, .-triangleNumber
	.section	.note.GNU-stack,"",@progbits