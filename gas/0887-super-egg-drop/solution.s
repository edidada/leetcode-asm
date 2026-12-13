	.text
	.globl	superEggDrop
	.type	superEggDrop, @function
superEggDrop:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	movl	%esi, %r13d
	leaq	dp887(%rip), %rbx
	movl	%r12d, %ecx
	incl	%ecx
	xorl	%eax, %eax
.L887z:
	movl	%eax, -4(%rbx,%rcx,4)
	decl	%ecx
	jne	.L887z
	xorl	%r8d, %r8d
.L887ml:
	incl	%r8d
	movl	%r12d, %ecx
.L887el:
	testl	%ecx, %ecx
	jle	.L887eld
	movslq	%ecx, %rax
	movl	-4(%rbx,%rax,4), %edx
	addl	(%rbx,%rax,4), %edx
	incl	%edx
	movl	%edx, (%rbx,%rax,4)
	decl	%ecx
	jmp	.L887el
.L887eld:
	movslq	%r12d, %rax
	cmpl	%r13d, (%rbx,%rax,4)
	jl	.L887ml
	movl	%r8d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	superEggDrop, .-superEggDrop
	.bss
	.align	32
dp887:
	.zero	512
	.section	.note.GNU-stack,"",@progbits