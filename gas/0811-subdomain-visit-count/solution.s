# LeetCode 811. Subdomain Visit Count
	.text
	.globl subdomainVisits
subdomainVisits:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $40, %rsp
	movq %rdi, 0(%rsp)
	movl %esi, 8(%rsp)
	movq %rdx, 16(%rsp)
	movl $0, n811(%rip)
	xorl %r12d, %r12d
1:	cmpl 8(%rsp), %r12d
	jge 6f
	movq 0(%rsp), %rax
	movslq %r12d, %rcx
	movq (%rax,%rcx,8), %r13
	# 计数
	xorl %r14d, %r14d
2:	movzbl (%r13), %eax
	cmpl $48, %eax
	jl 3f
	cmpl $57, %eax
	jg 3f
	leal (%r14,%r14,4), %r14d
	leal (%rax,%r14,2), %r14d
	subl $48, %r14d
	incq %r13
	jmp 2b
3:	incq %r13
	# 逐级后缀
31:	movq %r13, %r15
	call reg811
32:	movzbl (%r13), %eax
	testl %eax, %eax
	jz 35f
	cmpl $46, %eax
	jne 34f
	# 跳过点后作为下一后缀
	leaq 1(%r13), %r13
	jmp 31b
34:	incq %r13
	jmp 32b
35:	incl %r12d
	jmp 1b
6:	# 输出
	movl n811(%rip), %eax
	movslq %eax, %rdi
	testq %rdi, %rdi
	jnz 61f
	movl $1, %edi
61:	shlq $3, %rdi
	call malloc@PLT
	movq %rax, %rbx
	xorl %r12d, %r12d
62:	cmpl n811(%rip), %r12d
	jge 66f
	movl $32, %edi
	call malloc@PLT
	movq %rax, %r15
	movq %rax, %rdi
	leaq fmt811(%rip), %rsi
	movslq %r12d, %rcx
	leaq cnt811(%rip), %rdx
	movl (%rdx,%rcx,4), %edx
	movslq %r12d, %rcx
	imulq $96, %rcx, %rcx
	leaq name811(%rip), %r8
	addq %rcx, %r8
	call sprintf@PLT
	movslq %r12d, %rcx
	movq %r15, (%rbx,%rcx,8)
	incl %r12d
	jmp 62b
66:	movq 16(%rsp), %rax
	movl n811(%rip), %edx
	movl %edx, (%rax)
	movq %rbx, %rax
	addq $40, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

reg811:
	pushq %rbx
	pushq %r12
	subq $8, %rsp
	movq %r15, %r12
	xorl %ebx, %ebx
1:	cmpl n811(%rip), %ebx
	jge 3f
	movslq %ebx, %rcx
	imulq $96, %rcx, %rcx
	leaq name811(%rip), %rdi
	addq %rcx, %rdi
	movq %r12, %rsi
	call strcmp@PLT
	testl %eax, %eax
	jz 2f
	incl %ebx
	jmp 1b
2:	movslq %ebx, %rcx
	leaq cnt811(%rip), %rdx
	addl %r14d, (%rdx,%rcx,4)
	jmp 4f
3:	cmpl $400, n811(%rip)
	jge 4f
	movslq n811(%rip), %rcx
	imulq $96, %rcx, %rcx
	leaq name811(%rip), %rdi
	addq %rcx, %rdi
	movq %r12, %rsi
	call strcpy@PLT
	movslq n811(%rip), %rcx
	leaq cnt811(%rip), %rdx
	movl %r14d, (%rdx,%rcx,4)
	incl n811(%rip)
4:	addq $8, %rsp
	popq %r12
	popq %rbx
	ret
	.section .rodata
fmt811:	.string "%d %s"
	.bss
	.align 16
name811:	.space 38400
cnt811:	.space 1600
	.align 4
n811:	.space 4
	.section .note.GNU-stack,"",@progbits