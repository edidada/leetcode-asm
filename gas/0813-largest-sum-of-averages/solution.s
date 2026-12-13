# LeetCode 813. Largest Sum of Averages
	.text
	.globl largestSumOfAverages
largestSumOfAverages:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movl %edx, %r14d
	leaq pre813(%rip), %rbx
	movq $0, (%rbx)
	xorl %ecx, %ecx
1:	cmpl %r13d, %ecx
	jge 2f
	movsd (%rbx,%rcx,8), %xmm0
	cvtsi2sdl (%r12,%rcx,4), %xmm1
	addsd %xmm1, %xmm0
	movsd %xmm0, 8(%rbx,%rcx,8)
	incl %ecx
	jmp 1b
2:	leaq dp813(%rip), %r15
	movl $1, %ecx
3:	cmpl %r13d, %ecx
	jg 4f
	movsd (%rbx,%rcx,8), %xmm0
	cvtsi2sdl %ecx, %xmm1
	divsd %xmm1, %xmm0
	movl %ecx, %eax
	addl $101, %eax
	cltq
	movsd %xmm0, (%r15,%rax,8)
	incl %ecx
	jmp 3b
4:	movl $2, %r8d
5:	cmpl %r14d, %r8d
	jg 9f
	movl %r8d, %ecx
6:	cmpl %r13d, %ecx
	jg 8f
	movsd mone813(%rip), %xmm7
	movl %r8d, %r9d
	decl %r9d
7:	cmpl %ecx, %r9d
	jge 71f
	movl %r9d, %eax
	movl %r8d, %edx
	decl %edx
	imull $101, %edx, %edx
	addl %edx, %eax
	cltq
	movsd (%r15,%rax,8), %xmm0
	movsd (%rbx,%rcx,8), %xmm1
	subsd (%rbx,%r9,8), %xmm1
	movl %ecx, %eax
	subl %r9d, %eax
	cvtsi2sdl %eax, %xmm2
	divsd %xmm2, %xmm1
	addsd %xmm1, %xmm0
	maxsd %xmm0, %xmm7
	incl %r9d
	jmp 7b
71:	movl %ecx, %eax
	imull $101, %r8d, %edx
	addl %edx, %eax
	cltq
	movsd %xmm7, (%r15,%rax,8)
	incl %ecx
	jmp 6b
8:	incl %r8d
	jmp 5b
9:	movl %r14d, %eax
	imull $101, %eax, %eax
	addl %r13d, %eax
	cltq
	movsd (%r15,%rax,8), %xmm0
	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .rodata
	.align 8
mone813:	.double -1.0
	.bss
	.align 16
pre813:	.space 848
dp813:	.space 88200
	.section .note.GNU-stack,"",@progbits