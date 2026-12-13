# LeetCode 952. Largest Component Size by Common Factor
	.text
	.globl largestComponentSize
largestComponentSize:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $24, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	cmpl $0, init952(%rip)
	jne 3f
	movl $1, init952(%rip)
	# 最小质因子筛
	movl $2, %eax
1:	cmpl $100000, %eax
	jg 2f
	leaq spf952(%rip), %rdx
	movslq %eax, %rcx
	cmpl $0, (%rdx,%rcx,4)
	jne 12f
	movl %eax, %ecx
11:	cmpl $100000, %ecx
	jg 12f
	movslq %ecx, %rsi
	cmpl $0, (%rdx,%rsi,4)
	jne 111f
	movl %eax, (%rdx,%rsi,4)
111:	addl %eax, %ecx
	jmp 11b
12:	incl %eax
	jmp 1b
2:	# 并查集初始化
	movl $1, %eax
21:	cmpl $100000, %eax
	jg 3f
	leaq par952(%rip), %rdx
	movl %eax, (%rdx,%rax,4)
	leaq sz952(%rip), %rdx
	movl $1, (%rdx,%rax,4)
	incl %eax
	jmp 21b
3:	xorl %r14d, %r14d
4:	cmpl %r13d, %r14d
	jge 7f
	movslq %r14d, %rcx
	movl (%r12,%rcx,4), %r15d
	movl %r15d, %ebx
	xorl %eax, %eax
	movl %eax, (%rsp)
41:	cmpl $1, %ebx
	jle 45f
	leaq spf952(%rip), %rdx
	movslq %ebx, %rcx
	movl (%rdx,%rcx,4), %ecx
	testl %ecx, %ecx
	jnz 42f
	movl %ebx, %ecx
42:	movl %ecx, 8(%rsp)
43:	movl %ebx, %eax
	xorl %edx, %edx
	divl %ecx
	testl %edx, %edx
	jnz 44f
	movl %eax, %ebx
	jmp 43b
44:	movl (%rsp), %eax
	testl %eax, %eax
	jnz 441f
	movl %ecx, (%rsp)
	jmp 41b
441:	movl %eax, %edi
	movl %ecx, %esi
	call union952
	jmp 41b
45:	movl (%rsp), %eax
	testl %eax, %eax
	jz 6f
	movl %r15d, %edi
	movl %eax, %esi
	call union952
6:	incl %r14d
	jmp 4b
7:	# 统计
	xorl %r14d, %r14d
	xorl %ebx, %ebx
71:	cmpl %r13d, %r14d
	jge 8f
	movslq %r14d, %rcx
	movl (%r12,%rcx,4), %edi
	call find952
	movslq %eax, %rcx
	leaq cnt952(%rip), %rdx
	addl $1, (%rdx,%rcx,4)
	movl (%rdx,%rcx,4), %eax
	cmpl %ebx, %eax
	jle 72f
	movl %eax, %ebx
72:	incl %r14d
	jmp 71b
8:	movl %ebx, %eax
	addq $24, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

find952:
1:	leaq par952(%rip), %rdx
	movslq %edi, %rcx
	movl (%rdx,%rcx,4), %eax
	cmpl %edi, %eax
	je 2f
	movl %eax, %edi
	jmp 1b
2:	ret

union952:
	pushq %rbx
	pushq %r12
	subq $8, %rsp
	movl %edi, %r12d
	movl %esi, %ebx
	movl %r12d, %edi
	call find952
	movl %eax, %r12d
	movl %ebx, %edi
	call find952
	movl %eax, %ebx
	cmpl %ebx, %r12d
	je 9f
	leaq sz952(%rip), %rdx
	movslq %r12d, %rcx
	movl (%rdx,%rcx,4), %eax
	movslq %ebx, %rsi
	movl (%rdx,%rsi,4), %r8d
	cmpl %r8d, %eax
	jge 1f
	# swap: 让 r12 为大树
	movl %r12d, %r9d
	movl %ebx, %r12d
	movl %r9d, %ebx
	movl %eax, %r9d
	movl %r8d, %eax
	movl %r9d, %r8d
1:	leaq par952(%rip), %rdi
	movslq %ebx, %rcx
	movl %r12d, (%rdi,%rcx,4)
	addl %r8d, %eax
	movslq %r12d, %rcx
	movl %eax, (%rdx,%rcx,4)
9:	addq $8, %rsp
	popq %r12
	popq %rbx
	ret
	.bss
	.align 16
spf952:	.space 400004
par952:	.space 400004
sz952:	.space 400004
cnt952:	.space 400004
	.align 4
init952:	.space 4
	.section .note.GNU-stack,"",@progbits