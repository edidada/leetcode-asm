	.text
	.globl	profitableSchemes
	.type	profitableSchemes, @function
profitableSchemes:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movl	%edi, %r12d
	movl	%esi, %r13d
	movq	%rdx, %r14
	movq	%rcx, %r15
	movl	%r8d, %ebp
	leaq	dp879(%rip), %rbx
	movl	$10201, %ecx
	xorl	%eax, %eax
.L879z:
	movl	%eax, -4(%rbx,%rcx,4)
	decl	%ecx
	jne	.L879z
	movl	$1, (%rbx)
	xorl	%esi, %esi
.L879cl:
	cmpl	%ebp, %esi
	jge	.L879cld
	movslq	%esi, %rax
	movl	(%r14,%rax,4), %r9d
	movl	(%r15,%rax,4), %r8d
	movslq	%r9d, %rdx
	imulq	$404, %rdx, %rdx
	movl	%r12d, %r10d
.L879jl:
	cmpl	%r9d, %r10d
	jl	.L879jn
	movslq	%r10d, %rax
	imulq	$404, %rax, %rax
	leaq	(%rbx,%rax), %r11
	movq	%r11, %rdi
	subq	%rdx, %rdi
	movl	%r13d, %ecx
.L879kl:
	testl	%ecx, %ecx
	js	.L879kd
	movl	%ecx, %eax
	subl	%r8d, %eax
	jns	.L879kok
	xorl	%eax, %eax
.L879kok:
	movslq	%eax, %rax
	movl	(%rdi,%rax,4), %eax
	addl	(%r11,%rcx,4), %eax
	cmpl	$1000000007, %eax
	jb	.L879nm
	subl	$1000000007, %eax
.L879nm:
	movl	%eax, (%r11,%rcx,4)
	decl	%ecx
	jmp	.L879kl
.L879kd:
	decl	%r10d
	jmp	.L879jl
.L879jn:
	incl	%esi
	jmp	.L879cl
.L879cld:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
.L879sl:
	cmpl	%r12d, %r8d
	jg	.L879sld
	movslq	%r8d, %rax
	imulq	$404, %rax, %rax
	addq	%rbx, %rax
	movslq	%r13d, %rcx
	movl	(%rax,%rcx,4), %eax
	addl	%eax, %r9d
	cmpl	$1000000007, %r9d
	jb	.L879snm
	subl	$1000000007, %r9d
.L879snm:
	incl	%r8d
	jmp	.L879sl
.L879sld:
	movl	%r9d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	profitableSchemes, .-profitableSchemes
	.bss
	.align	32
dp879:
	.zero	40804
	.section	.note.GNU-stack,"",@progbits