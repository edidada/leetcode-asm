	.text
	.globl	trimBST
	.type	trimBST, @function
trimBST:
	testq	%rdi, %rdi
	jz	.L669null
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rdi, %rbx
	movl	%esi, %r12d
	movl	%edx, %r13d
.L669t:
	testq	%rbx, %rbx
	jz	.L669rn
	movl	(%rbx), %eax
	cmpl	%r12d, %eax
	jge	.L669hi
	movq	16(%rbx), %rbx
	jmp	.L669t
.L669hi:
	cmpl	%r13d, %eax
	jle	.L669in
	movq	8(%rbx), %rbx
	jmp	.L669t
.L669in:
	movq	8(%rbx), %rdi
	movl	%r12d, %esi
	movl	%r13d, %edx
	call	trimBST
	movq	%rax, 8(%rbx)
	movq	16(%rbx), %rdi
	movl	%r12d, %esi
	movl	%r13d, %edx
	call	trimBST
	movq	%rax, 16(%rbx)
	movq	%rbx, %rax
	jmp	.L669out
.L669rn:
	xorl	%eax, %eax
.L669out:
	popq	%r13
	popq	%r12
	popq	%rbx
	ret
.L669null:
	xorl	%eax, %eax
	ret
	.size	trimBST, .-trimBST
	.section	.note.GNU-stack,"",@progbits
