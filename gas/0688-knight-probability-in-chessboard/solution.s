# LeetCode 688. Knight Probability in Chessboard
	.text
	.globl knightProbability
knightProbability:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $40, %rsp
	movl %edi, %r12d
	movl %esi, %r13d
	imull %r12d, %edx
	addl %ecx, %edx
	movl %edx, 32(%rsp)
	leaq cur688(%rip), %r14
	leaq nxt688(%rip), %r15
	movq %r14, %rdi
	movl %r12d, %esi
	imull %r12d, %esi
	call zero688
	movslq 32(%rsp), %rax
	movsd one688(%rip), %xmm0
	movsd %xmm0, (%r14,%rax,8)
1:	testl %r13d, %r13d
	jle 2f
	movq %r14, %rdi
	movq %r15, %rsi
	movl %r12d, %edx
	call step688
	movq %r14, %rax
	movq %r15, %r14
	movq %rax, %r15
	decl %r13d
	jmp 1b
2:	movl %r12d, %eax
	imull %r12d, %eax
	movslq %eax, %rcx
	xorpd %xmm0, %xmm0
	xorl %eax, %eax
3:	cmpq %rcx, %rax
	jge 4f
	addsd (%r14,%rax,8), %xmm0
	incq %rax
	jmp 3b
4:	addq $40, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

# zero688(rdi=ptr, esi=count)
zero688:
	movslq %esi, %rcx
	xorl %eax, %eax
	pxor %xmm0, %xmm0
1:	cmpq %rcx, %rax
	jge 2f
	movsd %xmm0, (%rdi,%rax,8)
	incq %rax
	jmp 1b
2:	ret

# step688(rdi=cur, rsi=next, edx=n)
step688:
	pushq %rbx
	pushq %r12
	pushq %r13
	pushq %r14
	pushq %r15
	subq $16, %rsp
	movq %rdi, %r12
	movq %rsi, %r13
	movl %edx, %r14d
	movq %r13, %rdi
	movl %r14d, %esi
	imull %r14d, %esi
	call zero688
	xorl %r15d, %r15d
1:	cmpl %r14d, %r15d
	jge 8f
	xorl %ebx, %ebx
2:	cmpl %r14d, %ebx
	jge 7f
	movl %r15d, %eax
	imull %r14d, %eax
	addl %ebx, %eax
	cltq
	movsd (%r12,%rax,8), %xmm7
	xorpd %xmm0, %xmm0
	ucomisd %xmm0, %xmm7
	jbe 6f
	mulsd eighth688(%rip), %xmm7
	movl $0, (%rsp)
3:	cmpl $8, (%rsp)
	jge 6f
	movslq (%rsp), %rax
	leaq rows688(%rip), %rdx
	movl (%rdx,%rax,4), %r8d
	addl %r15d, %r8d
	leaq cols688(%rip), %rdx
	movl (%rdx,%rax,4), %r9d
	addl %ebx, %r9d
	testl %r8d, %r8d
	js 5f
	cmpl %r14d, %r8d
	jge 5f
	testl %r9d, %r9d
	js 5f
	cmpl %r14d, %r9d
	jge 5f
	movl %r8d, %eax
	imull %r14d, %eax
	addl %r9d, %eax
	cltq
	movsd (%r13,%rax,8), %xmm0
	addsd %xmm7, %xmm0
	movsd %xmm0, (%r13,%rax,8)
5:	incl (%rsp)
	jmp 3b
6:	incl %ebx
	jmp 2b
7:	incl %r15d
	jmp 1b
8:	addq $16, %rsp
	popq %r15
	popq %r14
	popq %r13
	popq %r12
	popq %rbx
	ret

	.section .rodata
	.align 8
one688:	.double 1.0
eighth688:	.double 0.125
	.align 4
rows688:	.long -2,-2,-1,-1,1,1,2,2
cols688:	.long -1,1,-2,2,-2,2,-1,1
	.bss
	.align 16
cur688:	.space 80000
nxt688:	.space 80000
	.section .note.GNU-stack,"",@progbits