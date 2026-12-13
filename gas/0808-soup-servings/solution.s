# LeetCode 808. Soup Servings
	.text
	.globl soupServings
soupServings:
	cmpl $4800, %edi
	jl 1f
	movsd one808(%rip), %xmm0
	ret
1:	pushq %rbx
	pushq %r12
	pushq %r13
	leal 24(%rdi), %eax
	cltd
	movl $25, %ecx
	idivl %ecx
	movl %eax, %r12d
	movl $1, %ebx
2:	cmpl %r12d, %ebx
	jg 6f
	movl $1, %r13d
3:	cmpl %r12d, %r13d
	jg 5f
	leal -4(%rbx), %edi
	movl %r13d, %esi
	call cell808
	movsd %xmm0, four808(%rip)
	leal -3(%rbx), %edi
	leal -1(%r13), %esi
	call cell808
	movsd four808(%rip), %xmm1
	addsd %xmm0, %xmm1
	movsd %xmm1, four808(%rip)
	leal -2(%rbx), %edi
	leal -2(%r13), %esi
	call cell808
	movsd four808(%rip), %xmm1
	addsd %xmm0, %xmm1
	movsd %xmm1, four808(%rip)
	leal -1(%rbx), %edi
	leal -3(%r13), %esi
	call cell808
	movsd four808(%rip), %xmm1
	addsd %xmm0, %xmm1
	movsd %xmm1, four808(%rip)
	movsd four808(%rip), %xmm0
	mulsd qtr808(%rip), %xmm0
	imull $201, %ebx, %eax
	addl %r13d, %eax
	cltq
	leaq memo808(%rip), %rdx
	movsd %xmm0, (%rdx,%rax,8)
	incl %r13d
	jmp 3b
5:	incl %ebx
	jmp 2b
6:	movl %r12d, %edi
	movl %r12d, %esi
	call cell808
	popq %r13
	popq %r12
	popq %rbx
	ret

# cell808(a=edi, b=esi) -> xmm0
cell808:
	testl %edi, %edi
	jg 1f
	testl %esi, %esi
	jg 2f
	movsd half808(%rip), %xmm0
	ret
2:	movsd one808(%rip), %xmm0
	ret
1:	testl %esi, %esi
	jg 3f
	xorpd %xmm0, %xmm0
	ret
3:	imull $201, %edi, %eax
	addl %esi, %eax
	cltq
	leaq memo808(%rip), %rdx
	movsd (%rdx,%rax,8), %xmm0
	ret

	.section .rodata
	.align 8
one808:	.double 1.0
half808:	.double 0.5
qtr808:	.double 0.25
	.bss
	.align 16
memo808:	.space 323208
four808:	.space 8
	.section .note.GNU-stack,"",@progbits