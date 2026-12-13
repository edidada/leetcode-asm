# LeetCode 954. Array of Doubled Pairs
	.text
	.globl canReorderDoubled
canReorderDoubled:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	movq %rdi, %r12
	movl %esi, %r13d
	testl $1, %r13d
	jnz 9f
	leaq cnt954(%rip), %rbx
	xorl %ecx, %ecx
1:	cmpl $100001, %ecx
	jge 2f
	movl $0, (%rbx,%rcx,4)
	incl %ecx
	jmp 1b
2:	xorl %ecx, %ecx
3:	cmpl %r13d, %ecx
	jge 4f
	movl (%r12,%rcx,4), %eax
	testl %eax, %eax
	jns 31f
	negl %eax
31:	incl (%rbx,%rax,4)
	incl %ecx
	jmp 3b
4:	movl (%rbx), %eax
	testl $1, %eax
	jnz 9f
	movl $1, %r14d
5:	cmpl $100000, %r14d
	jg 8f
	movl (%rbx,%r14,4), %r15d
	testl %r15d, %r15d
	jz 7f
	leal (%r14,%r14), %eax
	cmpl $100000, %eax
	jg 9f
	movl (%rbx,%rax,4), %edx
	cmpl %r15d, %edx
	jl 9f
	subl %r15d, %edx
	movl %edx, (%rbx,%rax,4)
7:	incl %r14d
	jmp 5b
8:	movl $1, %eax
	jmp 10f
9:	xorl %eax, %eax
10:	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 16
cnt954:	.space 400004
	.section .note.GNU-stack,"",@progbits