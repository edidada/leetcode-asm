# LeetCode 686. Repeated String Match
	.text
	.globl repeatedStringMatch
repeatedStringMatch:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movq %rsi, %r13
	call strlen@PLT
	movq %rax, %r14
	movq %r13, %rdi
	call strlen@PLT
	movq %rax, %r15
	# cnt = ceil(lenB/lenA) 至少 1
	xorl %ebx, %ebx
	testq %r14, %r14
	jz 9f
	movq %r15, %rax
	xorl %edx, %edx
	divq %r14
	testq %rdx, %rdx
	jz 1f
	incq %rax
1:	testq %rax, %rax
	jnz 2f
	movq $1, %rax
2:	movq %rax, %rbx
	# 两轮：cnt，再 cnt+1
	movq %rbx, (%rsp)
3:	movq (%rsp), %rdi
	incq %rdi
	imulq %r14, %rdi
	addq $1, %rdi
	call malloc@PLT
	movq %rax, %r8
	xorl %ecx, %ecx
4:	cmpq (%rsp), %rcx
	jge 6f
	xorl %edx, %edx
5:	cmpq %r14, %rdx
	jge 51f
	movq %rcx, %rax
	imulq %r14, %rax
	addq %rdx, %rax
	movb (%r12,%rdx), %r9b
	movb %r9b, (%r8,%rax)
	incq %rdx
	jmp 5b
51:	incq %rcx
	jmp 4b
6:	movq (%rsp), %rax
	imulq %r14, %rax
	movb $0, (%r8,%rax)
	movq %r8, %rdi
	movq %r13, %rsi
	call strstr@PLT
	testq %rax, %rax
	jnz 7f
	cmpq %rbx, (%rsp)
	jne 8f
	incq (%rsp)
	jmp 3b
7:	movq (%rsp), %rax
	jmp 10f
8:	movq $-1, %rax
	jmp 10f
9:	movq $-1, %rax
10:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret
	.section .note.GNU-stack,"",@progbits