# LeetCode 658. Find K Closest Elements
	.text
	.globl findClosestElements
findClosestElements:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movl %esi, %r13d
	movl %edx, %r14d
	movl %ecx, %r15d
	movq %r8, %rbx
	xorl %eax, %eax
	movl %r13d, %edx
	subl %r14d, %edx
1:	cmpl %edx, %eax
	jge 2f
	leal (%rax,%rdx), %ecx
	sarl $1, %ecx
	movl %r15d, %r8d
	subl (%r12,%rcx,4), %r8d
	leal (%rcx,%r14), %r9d
	movl (%r12,%r9,4), %r10d
	subl %r15d, %r10d
	cmpl %r10d, %r8d
	jle 3f
	leal 1(%rcx), %eax
	jmp 1b
3:	movl %ecx, %edx
	jmp 1b
2:	movl %eax, (%rsp)
	movl %r14d, %edi
	shlq $2, %rdi
	call malloc@PLT
	movl (%rsp), %ecx
	xorl %edx, %edx
4:	cmpl %r14d, %edx
	jge 5f
	leal (%rcx,%rdx), %r8d
	movl (%r12,%r8,4), %r9d
	movl %r9d, (%rax,%rdx,4)
	incl %edx
	jmp 4b
5:	movl %r14d, (%rbx)
	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits