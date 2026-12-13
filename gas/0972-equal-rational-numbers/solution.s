# LeetCode 972. Equal Rational Numbers
	.text
	.globl isRationalEqual
isRationalEqual:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $56, %rsp
	movq %rdi, %r12
	movq %rsi, %r13
	movq %r12, %rdi
	leaq 0(%rsp), %rsi
	leaq 8(%rsp), %rdx
	call parse972
	movq %r13, %rdi
	leaq 16(%rsp), %rsi
	leaq 24(%rsp), %rdx
	call parse972
	movq 0(%rsp), %rax
	imulq 24(%rsp), %rax
	movq 16(%rsp), %rdx
	imulq 8(%rsp), %rdx
	cmpq %rdx, %rax
	sete %al
	movzbl %al, %eax
	addq $56, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

# parse972(rdi=str, rsi=numOut, rdx=denOut)
parse972:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $40, %rsp
	movq %rsi, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rdi, %r12
	xorl %r13d, %r13d
	xorl %r14d, %r14d
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	movl $0, 16(%rsp)
1:	movzbl (%r12), %eax
	cmpl $48, %eax
	jl 2f
	cmpl $57, %eax
	jg 2f
	leaq (%r13,%r13,4), %r13
	leaq (%rax,%r13,2), %r13
	subq $48, %r13
	incq %r12
	jmp 1b
2:	cmpb $46, (%r12)
	jne 6f
	incq %r12
3:	movzbl (%r12), %eax
	cmpl $48, %eax
	jl 4f
	cmpl $57, %eax
	jg 4f
	leaq (%r14,%r14,4), %r14
	leaq (%rax,%r14,2), %r14
	subq $48, %r14
	incl %ebx
	incq %r12
	jmp 3b
4:	cmpb $40, (%r12)
	jne 6f
	incq %r12
5:	movzbl (%r12), %eax
	cmpl $48, %eax
	jl 51f
	cmpl $57, %eax
	jg 51f
	leaq (%r15,%r15,4), %r15
	leaq (%rax,%r15,2), %r15
	subq $48, %r15
	incl 16(%rsp)
	incq %r12
	jmp 5b
51:	incq %r12
6:	leaq pow972(%rip), %rdx
	movslq %ebx, %rcx
	movq (%rdx,%rcx,8), %r8
	movslq 16(%rsp), %rcx
	testq %rcx, %rcx
	jnz 8f
	movq %r8, %r9
	movq %r13, %rax
	imulq %r8, %rax
	addq %r14, %rax
	jmp 9f
8:	movq (%rdx,%rcx,8), %r10
	decq %r10
	movq %r8, %r9
	imulq %r10, %r9
	movq %r13, %rax
	imulq %r9, %rax
	movq %r14, %rcx
	imulq %r10, %rcx
	addq %rcx, %rax
	addq %r15, %rax
9:	movq %rax, %r12
	movq %r9, %r13
	testq %r13, %r13
	jz 10f
	movq %r12, %rdi
	movq %r13, %rsi
	call gcd972
	movq %rax, %rcx
	movq %r12, %rax
	cqto
	idivq %rcx
	movq %rax, %r12
	movq %r13, %rax
	cqto
	idivq %rcx
	movq %rax, %r13
10:	movq 0(%rsp), %rax
	movq %r12, (%rax)
	movq 8(%rsp), %rax
	movq %r13, (%rax)
	addq $40, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

gcd972:
	movq %rdi, %rax
	movq %rsi, %rcx
1:	testq %rcx, %rcx
	jz 2f
	xorl %edx, %edx
	divq %rcx
	movq %rcx, %rax
	movq %rdx, %rcx
	jmp 1b
2:	ret
	.section .rodata
	.align 8
pow972:	.quad 1
	.quad 10
	.quad 100
	.quad 1000
	.quad 10000
	.quad 100000
	.quad 1000000
	.quad 10000000
	.quad 100000000
	.quad 1000000000
	.quad 10000000000
	.quad 100000000000
	.quad 1000000000000
	.section .note.GNU-stack,"",@progbits