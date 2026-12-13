# LeetCode 880. Decoded String at Index
	.text
	.globl decodeAtIndex
decodeAtIndex:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movslq %esi, %r13
	movq %r12, %rdi
	call strlen@PLT
	movq %rax, %r14
	xorl %ebx, %ebx
	xorl %r15d, %r15d
1:	cmpq %r14, %r15
	jge 4f
	movzbl (%r12,%r15), %eax
	cmpl $48, %eax
	jl 2f
	cmpl $57, %eax
	jg 2f
	subl $48, %eax
	movslq %eax, %rdx
	imulq %rdx, %rbx
	jmp 11f
2:	incq %rbx
11:	movq $2000000000, %rax
	cmpq %rax, %rbx
	jle 3f
	movq %rax, %rbx
3:	incq %r15
	jmp 1b
4:	movq %r14, %r15
	decq %r15
5:	testq %r15, %r15
	js 9f
	movzbl (%r12,%r15), %eax
	cmpl $48, %eax
	jl 6f
	cmpl $57, %eax
	jg 6f
	subl $48, %eax
	movslq %eax, %rcx
	movq %rbx, %rax
	xorl %edx, %edx
	divq %rcx
	movq %rax, %rbx
	movq %r13, %rax
	decq %rax
	xorl %edx, %edx
	divq %rbx
	leaq 1(%rdx), %r13
	jmp 8f
6:	cmpq %rbx, %r13
	jne 7f
	jmp 10f
7:	decq %rbx
8:	decq %r15
	jmp 5b
9:	xorl %r15d, %r15d
10:	movl $2, %edi
	call malloc@PLT
	movb (%r12,%r15), %dl
	movb %dl, (%rax)
	movb $0, 1(%rax)
	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits