	.text
	.globl	find132pattern
	.type	find132pattern, @function
find132pattern:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	cmpl	$3, %r13d
	jl	.L456no
	leaq	stk456(%rip), %r14
	xorl	%r15d, %r15d
	movl	$0x80000000, %ebp
	movl	%r13d, %ebx
	decl	%ebx
.L456loop:
	testl	%ebx, %ebx
	js	.L456no
	movl	(%r12,%rbx,4), %eax
	cmpl	%ebp, %eax
	jl	.L456yes
.L456pop:
	testl	%r15d, %r15d
	jz	.L456push
	movslq	%r15d, %rdx
	movl	-4(%r14,%rdx,4), %edx
	cmpl	%edx, %eax
	jle	.L456push
	movl	%edx, %ebp
	decl	%r15d
	jmp	.L456pop
.L456push:
	movslq	%r15d, %rdx
	movl	%eax, (%r14,%rdx,4)
	incl	%r15d
	decl	%ebx
	jmp	.L456loop
.L456yes:
	movl	$1, %eax
	jmp	.L456ret
.L456no:
	xorl	%eax, %eax
.L456ret:
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	find132pattern, .-find132pattern
	.bss
	.align	32
stk456:
	.zero	1048576
	.section	.note.GNU-stack,"",@progbits