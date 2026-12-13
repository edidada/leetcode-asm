# LeetCode 955. Delete Columns to Make Sorted II
	.text
	.globl minDeletionSize
minDeletionSize:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $112, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movq (%r12), %rdi
	call strlen@PLT
	movq %rax, %r14
	xorl %ecx, %ecx
1:	cmpl %r13d, %ecx
	jge 2f
	movl $0, (%rsp,%rcx,4)
	incl %ecx
	jmp 1b
2:	xorl %ebx, %ebx
	xorl %r15d, %r15d
3:	cmpq %r14, %r15
	jge 9f
	movl $0, 100(%rsp)
	xorl %ecx, %ecx
4:	cmpl %r13d, %ecx
	jge 6f
	cmpl $0, (%rsp,%rcx,4)
	jne 5f
	movq (%r12,%rcx,8), %rax
	movzbl (%rax,%r15), %edx
	movzbl -1(%rax,%r15), %r8d
	cmpl %r8d, %edx
	jge 5f
	movl $1, 100(%rsp)
	jmp 6f
5:	incl %ecx
	jmp 4b
6:	cmpl $0, 100(%rsp)
	je 61f
	incl %ebx
	jmp 8f
61:	xorl %ecx, %ecx
62:	cmpl %r13d, %ecx
	jge 8f
	cmpl $0, (%rsp,%rcx,4)
	jne 7f
	movq (%r12,%rcx,8), %rax
	movzbl (%rax,%r15), %edx
	movzbl -1(%rax,%r15), %r8d
	cmpl %r8d, %edx
	jle 7f
	movl $1, (%rsp,%rcx,4)
7:	incl %ecx
	jmp 62b
8:	incl %r15d
	jmp 3b
9:	movl %ebx, %eax
	addq $112, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits