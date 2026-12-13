# LeetCode 684. Redundant Connection
	.text
	.globl findRedundantConnection
findRedundantConnection:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	movq %rdi, %r12
	movl %esi, %r13d
	leaq par684(%rip), %rbx
	xorl %ecx, %ecx
1:	cmpl %r13d, %ecx
	jg 2f
	movl %ecx, (%rbx,%rcx,4)
	incl %ecx
	jmp 1b
2:	xorl %r14d, %r14d
3:	cmpl %r13d, %r14d
	jge 9f
	movq (%r12,%r14,8), %rax
	movl (%rax), %r8d
	movl 4(%rax), %r9d
	# find r8
	movl %r8d, %eax
4:	movl (%rbx,%rax,4), %edx
	cmpl %edx, %eax
	je 5f
	movl %edx, %eax
	jmp 4b
5:	movl %eax, %r8d
	movl %r9d, %eax
6:	movl (%rbx,%rax,4), %edx
	cmpl %edx, %eax
	je 7f
	movl %edx, %eax
	jmp 6b
7:	cmpl %eax, %r8d
	jne 8f
	movq (%r12,%r14,8), %rax
	jmp 10f
8:	movl %r8d, (%rbx,%rax,4)
	incl %r14d
	jmp 3b
9:	movq (%r12), %rax
10:	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 16
par684:	.space 4004
	.section .note.GNU-stack,"",@progbits