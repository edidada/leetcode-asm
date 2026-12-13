	.text
	.globl	findMaxLength
	.type	findMaxLength, @function
findMaxLength:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	movq	%rdi, %r12
	movl	%esi, %r13d
	leaq	first525(%rip), %r14
	movl	%r13d, %ecx
	addl	%r13d, %ecx
	incl	%ecx
	xorl	%eax, %eax
.L525z:
	cmpl	%ecx, %eax
	jge	.L525zd
	movl	$-1, (%r14,%rax,4)
	incl	%eax
	jmp	.L525z
.L525zd:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
.L525loop:
	cmpl	%r13d, %r9d
	jge	.L525done
	movl	(%r12,%r9,4), %eax
	testl	%eax, %eax
	je	.L525dec
	incl	%r8d
	jmp	.L525after
.L525dec:
	decl	%r8d
.L525after:
	testl	%r8d, %r8d
	jne	.L525notzero
	movl	%r9d, %eax
	incl	%eax
	cmpl	%r10d, %eax
	jle	.L525next
	movl	%eax, %r10d
	jmp	.L525next
.L525notzero:
	movl	%r8d, %eax
	addl	%r13d, %eax
	movslq	%eax, %rax
	movl	(%r14,%rax,4), %edx
	cmpl	$-1, %edx
	jne	.L525seen
	movl	%r9d, (%r14,%rax,4)
	jmp	.L525next
.L525seen:
	movl	%r9d, %ecx
	subl	%edx, %ecx
	cmpl	%r10d, %ecx
	jle	.L525next
	movl	%ecx, %r10d
.L525next:
	incl	%r9d
	jmp	.L525loop
.L525done:
	movl	%r10d, %eax
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	findMaxLength, .-findMaxLength
	.bss
	.align	32
first525:
	.zero	800020
	.section	.note.GNU-stack,"",@progbits