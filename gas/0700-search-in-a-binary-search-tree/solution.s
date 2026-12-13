	.text
	.globl	searchBST
	.type	searchBST, @function
searchBST:
.L700loop:
	testq	%rdi, %rdi
	jz	.L700null
	movl	(%rdi), %eax
	cmpl	%eax, %esi
	je	.L700hit
	jl	.L700goL
	movq	16(%rdi), %rdi
	jmp	.L700loop
.L700goL:
	movq	8(%rdi), %rdi
	jmp	.L700loop
.L700hit:
	movq	%rdi, %rax
	ret
.L700null:
	xorl	%eax, %eax
	ret
	.size	searchBST, .-searchBST
	.section	.note.GNU-stack,"",@progbits
