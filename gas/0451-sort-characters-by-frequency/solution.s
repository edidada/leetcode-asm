	.text
	.globl	frequencySort
	.type	frequencySort, @function
frequencySort:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	leaq	cnt451(%rip), %r13
	xorl	%ecx, %ecx
.L451z:
	movl	$0, (%r13,%rcx,4)
	incl	%ecx
	cmpl	$128, %ecx
	jl	.L451z
	xorl	%ebx, %ebx
.L451c:
	movzbl	(%r12,%rbx), %eax
	testb	%al, %al
	je	.L451cd
	incl	(%r13,%rax,4)
	incl	%ebx
	jmp	.L451c
.L451cd:
	leaq	out451(%rip), %r14
	xorl	%r15d, %r15d
.L451loop:
	movl	$-1, %r8d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
.L451find:
	cmpl	$128, %ecx
	jge	.L451findd
	movl	(%r13,%rcx,4), %eax
	cmpl	%r9d, %eax
	jle	.L451fnext
	movl	%eax, %r9d
	movl	%ecx, %r8d
.L451fnext:
	incl	%ecx
	jmp	.L451find
.L451findd:
	cmpl	$-1, %r8d
	je	.L451done
	movl	%r9d, %ecx
.L451rep:
	movb	%r8b, (%r14,%r15)
	incl	%r15d
	decl	%ecx
	jnz	.L451rep
	movl	$0, (%r13,%r8,4)
	jmp	.L451loop
.L451done:
	movb	$0, (%r14,%r15)
	movq	%r14, %rax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	frequencySort, .-frequencySort
	.bss
	.align	32
cnt451:
	.zero	512
out451:
	.zero	65536
	.section	.note.GNU-stack,"",@progbits