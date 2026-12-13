# LeetCode 963. Minimum Area Rectangle II
	.text
	.globl minAreaFreeRect
minAreaFreeRect:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movsd big963(%rip), %xmm7
	xorl %r14d, %r14d
1:	cmpl %r13d, %r14d
	jge 8f
	movq (%r12,%r14,8), %rax
	movq %rax, (%rsp)
	movq %rax, 8(%rsp)
	xorl %r15d, %r15d
2:	cmpl %r13d, %r15d
	jge 7f
	xorl %ebx, %ebx
3:	cmpl %r13d, %ebx
	jge 6f
	movq (%rsp), %rax
	movslq %r15d, %rcx
	movl (%rax,%rcx,4), %r8d
	movl 4(%rax,%rcx,4), %r9d
	movq (%r12,%r14,8), %rax
	movslq %r14d, %rcx
	movl (%rax,%rcx,4), %r10d
	movl 4(%rax,%rcx,4), %r11d
	subl %r10d, %r8d
	subl %r11d, %r9d
	movq (%rsp), %rax
	movslq %ebx, %rcx
	movl (%rax,%rcx,4), %r10d
	movl 4(%rax,%rcx,4), %r11d
	movq (%r12,%r14,8), %rax
	movslq %r14d, %rcx
	subl (%rax,%rcx,4), %r10d
	subl 4(%rax,%rcx,4), %r11d
	# dot
	movl %r8d, %eax
	imull %r10d, %eax
	movl %r9d, %edx
	imull %r11d, %edx
	addl %edx, %eax
	testl %eax, %eax
	jnz 5f
	# cross
	movl %r8d, %eax
	imull %r11d, %eax
	movl %r9d, %edx
	imull %r10d, %edx
	subl %edx, %eax
	testl %eax, %eax
	jz 5f
	movl %eax, %edx
	negl %edx
	cmovsl %eax, %edx
	cvtsi2sdl %edx, %xmm0
	minsd %xmm7, %xmm0
	movsd %xmm0, %xmm7
5:	incl %ebx
	jmp 3b
6:	incl %r15d
	jmp 2b
7:	incl %r14d
	jmp 1b
8:	movsd big963(%rip), %xmm0
	ucomisd %xmm0, %xmm7
	jne 9f
	xorpd %xmm0, %xmm0
	jmp 10f
9:	movsd %xmm7, %xmm0
10:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .rodata
	.align 8
big963:	.double 1000000000000.0
	.section .note.GNU-stack,"",@progbits