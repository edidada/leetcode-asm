# 445. Add Two Numbers II
# struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2)
	.text
	.globl	addTwoNumbers
	.type	addTwoNumbers, @function
.L445_rev:
	xorl	%eax, %eax
.L445_rl:
	testq	%rdi, %rdi
	jz	.L445_rd
	movq	8(%rdi), %rdx
	movq	%rax, 8(%rdi)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	jmp	.L445_rl
.L445_rd:
	ret
addTwoNumbers:
	pushq	%rbx
	pushq	%rbp
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
	movq	%rdi, %rbx
	movq	%rsi, %r12
	movq	%rbx, %rdi
	call	.L445_rev
	movq	%rax, %r13
	movq	%r12, %rdi
	call	.L445_rev
	movq	%rax, %r14
	xorl	%r15d, %r15d
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
.L445_loop:
	movl	%r15d, %eax
	testq	%r13, %r13
	jz	.L445_n1
	addl	(%r13), %eax
	movq	8(%r13), %r13
.L445_n1:
	testq	%r14, %r14
	jz	.L445_n2
	addl	(%r14), %eax
	movq	8(%r14), %r14
.L445_n2:
	xorl	%edx, %edx
	cmpl	$10, %eax
	jl	.L445_noc
	subl	$10, %eax
	movl	$1, %edx
.L445_noc:
	movl	%edx, %r15d
	movq	%rax, (%rsp)
	movl	$16, %edi
	call	malloc@PLT
	movq	(%rsp), %rdx
	movl	%edx, (%rax)
	movq	$0, 8(%rax)
	testq	%rbp, %rbp
	jnz	.L445_app
	movq	%rax, %rbp
	movq	%rax, %rbx
	jmp	.L445_cont
.L445_app:
	movq	%rax, 8(%rbx)
	movq	%rax, %rbx
.L445_cont:
	movl	%r15d, %edx
	orq	%r13, %rdx
	orq	%r14, %rdx
	jnz	.L445_loop
	movq	%rbp, %rdi
	call	.L445_rev
	addq	$24, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbp
	popq	%rbx
	ret
	.size	addTwoNumbers, .-addTwoNumbers
	.section .note.GNU-stack,"",@progbits