# LeetCode 636. Exclusive Time of Functions
	.text
	.globl exclusiveTime
exclusiveTime:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $56, %rsp
	movl %edi, 0(%rsp)
	movq %rsi, 8(%rsp)
	movl %edx, 16(%rsp)
	movq %rcx, 24(%rsp)
	movslq %edi, %rcx
	leaq res636(%rip), %rdi
	xorl %eax, %eax
1:	cmpq %rcx, %rax
	jge 2f
	movl $0, (%rdi,%rax,4)
	incq %rax
	jmp 1b
2:	movl $0, top636(%rip)
	xorl %r12d, %r12d
3:	cmpl 16(%rsp), %r12d
	jge 8f
	movq 8(%rsp), %rax
	movslq %r12d, %rcx
	movq (%rax,%rcx,8), %r13
	# id
	xorl %r14d, %r14d
4:	movzbl (%r13), %eax
	cmpl $48, %eax
	jl 5f
	cmpl $57, %eax
	jg 5f
	leal (%r14,%r14,4), %r14d
	leal (%rax,%r14,2), %r14d
	subl $48, %r14d
	incq %r13
	jmp 4b
5:	incq %r13
	movzbl (%r13), %r15d
	# 跳到时间戳
6:	movzbl (%r13), %eax
	testl %eax, %eax
	jz 61f
	cmpl $58, %eax
	je 62f
	incq %r13
	jmp 6b
62:	incq %r13
61:	xorl %ebx, %ebx
7:	movzbl (%r13), %eax
	cmpl $48, %eax
	jl 71f
	cmpl $57, %eax
	jg 71f
	leal (%rbx,%rbx,4), %ebx
	leal (%rax,%rbx,2), %ebx
	subl $48, %ebx
	incq %r13
	jmp 7b
71:	cmpl $115, %r15d
	jne 72f
	movslq top636(%rip), %rcx
	leaq stk636(%rip), %rdx
	movl %r14d, (%rdx,%rcx,4)
	leaq stt636(%rip), %rdx
	movl %ebx, (%rdx,%rcx,4)
	incl top636(%rip)
	jmp 73f
72:	decl top636(%rip)
	movslq top636(%rip), %rcx
	leaq stk636(%rip), %rdx
	movl (%rdx,%rcx,4), %r14d
	leaq stt636(%rip), %rdx
	movl (%rdx,%rcx,4), %eax
	movl %ebx, %edx
	subl %eax, %edx
	incl %edx
	leaq res636(%rip), %rdi
	movslq %r14d, %rcx
	addl %edx, (%rdi,%rcx,4)
	cmpl $0, top636(%rip)
	jle 73f
	movslq top636(%rip), %rcx
	decl %ecx
	movslq %ecx, %rcx
	leaq stk636(%rip), %rax
	movl (%rax,%rcx,4), %eax
	movslq %eax, %rcx
	subl %edx, (%rdi,%rcx,4)
73:	incl %r12d
	jmp 3b
8:	movslq 0(%rsp), %rdi
	shlq $2, %rdi
	call malloc@PLT
	movq %rax, %rbx
	movl 0(%rsp), %ecx
	xorl %edx, %edx
9:	cmpl %ecx, %edx
	jge 10f
	movslq %edx, %rsi
	leaq res636(%rip), %rdi
	movl (%rdi,%rsi,4), %r8d
	movl %r8d, (%rbx,%rsi,4)
	incl %edx
	jmp 9b
10:	movq 24(%rsp), %rax
	movl 0(%rsp), %edx
	movl %edx, (%rax)
	movq %rbx, %rax
	addq $56, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.bss
	.align 16
res636:	.space 4096
stk636:	.space 4096
stt636:	.space 4096
	.align 4
top636:	.space 4
	.section .note.GNU-stack,"",@progbits