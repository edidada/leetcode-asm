# LeetCode 837. New 21 Game
	.text
	.globl new21Game
new21Game:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movl %edi, %r12d
	movl %esi, %r13d
	movl %edx, %r14d
	testl %r13d, %r13d
	jnz 1f
	movsd one837(%rip), %xmm0
	jmp 9f
1:	leaq dp837(%rip), %rbx
	xorpd %xmm0, %xmm0
	movsd %xmm0, win837(%rip)
	movl %r12d, %r15d
2:	testl %r15d, %r15d
	js 8f
	cmpl %r13d, %r15d
	jl 3f
	movsd one837(%rip), %xmm1
	jmp 4f
3:	movsd win837(%rip), %xmm1
	cvtsi2sdl %r14d, %xmm2
	divsd %xmm2, %xmm1
4:	movl %r15d, %eax
	cltq
	movsd %xmm1, (%rbx,%rax,8)
	movsd win837(%rip), %xmm3
	addsd %xmm1, %xmm3
	movsd %xmm3, win837(%rip)
	movl %r15d, %eax
	addl %r14d, %eax
	cmpl %r12d, %eax
	jg 5f
	cltq
	movsd (%rbx,%rax,8), %xmm2
	movsd win837(%rip), %xmm3
	subsd %xmm2, %xmm3
	movsd %xmm3, win837(%rip)
5:	decl %r15d
	jmp 2b
8:	movsd (%rbx), %xmm0
9:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .rodata
	.align 8
one837:	.double 1.0
	.bss
	.align 16
dp837:	.space 80040
win837:	.space 8
	.section .note.GNU-stack,"",@progbits