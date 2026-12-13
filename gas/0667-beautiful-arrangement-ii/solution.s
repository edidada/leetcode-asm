# LeetCode 667. Beautiful Arrangement II
	.text
	.globl constructArray
constructArray:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	movl %edi, %r12d
	movl %esi, %r13d
	movq %rdx, %rbx
	movl %r12d, %edi
	shlq $2, %rdi
	call malloc@PLT
	movq %rax, %r14
	movl $1, (%r14)
	movl $1, %r15d
	movl %r13d, %r8d
	incl %r8d
	movl $1, %ecx
1:	cmpl %r13d, %ecx
	jg 4f
	testl $1, %ecx
	jz 2f
	movl %r8d, (%r14,%rcx,4)
	decl %r8d
	jmp 3f
2:	movl %r15d, (%r14,%rcx,4)
	incl %r15d
3:	incl %ecx
	jmp 1b
4:	cmpl %r12d, %ecx
	jge 5f
	leal 1(%rcx), %edx
	movl %edx, (%r14,%rcx,4)
	incl %ecx
	jmp 4b
5:	movl %r12d, (%rbx)
	movq %r14, %rax
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits